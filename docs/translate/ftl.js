// Fluent (.ftl) helpers shared by the translation review page, its Worker
// (site/translation-review-worker) and test/unit/translateFtl.test.ts.
// Only the subset our locale files use: messages, multi-line values, select
// expressions and `##` section comments. No attributes or terms.

const MESSAGE = /^([a-zA-Z][a-zA-Z0-9_-]*)\s*=\s?(.*)$/;

/**
 * @param {string} text
 * @returns {Map<string, {value: string, section: string, start: number, end: number}>}
 *   start/end are line indexes; end is exclusive.
 */
export function parse(text) {
  const lines = text.replace(/\r\n?/g, "\n").split("\n");
  const out = new Map();
  let section = "";
  for (let i = 0; i < lines.length; i++) {
    const heading = /^##\s+(.*)$/.exec(lines[i]);
    if (heading) section = heading[1].trim();
    const m = MESSAGE.exec(lines[i]);
    if (!m) continue;
    let end = i + 1;
    // A value continues over indented lines, and over blank lines followed by one.
    for (let j = i + 1; j < lines.length; j++) {
      if (/^\s+\S/.test(lines[j])) end = j + 1;
      else if (lines[j].trim()) break;
    }
    const block = lines.slice(i + 1, end);
    const indent = Math.min(
      ...block.filter((l) => l.trim()).map((l) => l.match(/^ */)[0].length),
    );
    const body = block.map((l) => (l.trim() ? l.slice(indent) : ""));
    const first = m[2].trim();
    const value = (first ? [first, ...body] : body).join("\n");
    out.set(m[1], { value, section, start: i, end });
    i = end - 1;
  }
  return out;
}

/** @param {string} key @param {string} value */
export function serialize(key, value) {
  const lines = value.replace(/\r\n?/g, "\n").trim().split("\n");
  if (lines.length === 1) return `${key} = ${lines[0]}`;
  return [`${key} =`, ...lines.map((l) => (l.trim() ? `    ${l}` : ""))].join(
    "\n",
  );
}

/**
 * Replace (or append) the given messages, leaving every other line untouched.
 * @param {string} text @param {Record<string, string>} edits key -> new value
 */
export function apply(text, edits) {
  const eol = text.includes("\r\n") ? "\r\n" : "\n";
  const lines = text.replace(/\r\n?/g, "\n").split("\n");
  const parsed = parse(text);
  // Unchanged values keep their original bytes (indent, line endings).
  const keys = Object.keys(edits).filter(
    (k) => parsed.get(k)?.value !== edits[k].replace(/\r\n?/g, "\n").trim(),
  );
  const missing = keys.filter((k) => !parsed.has(k));
  // Bottom-up so earlier line indexes stay valid.
  const found = keys
    .filter((k) => parsed.has(k))
    .sort((a, b) => parsed.get(b).start - parsed.get(a).start);
  for (const key of found) {
    const { start, end } = parsed.get(key);
    lines.splice(start, end - start, ...serialize(key, edits[key]).split("\n"));
  }
  if (missing.length) {
    while (lines.length && !lines[lines.length - 1].trim()) lines.pop();
    for (const k of missing) lines.push(...serialize(k, edits[k]).split("\n"));
    lines.push("");
  }
  return lines.join(eol);
}

/** Variables such as `{ $count }`, as a sorted list (duplicates collapsed). */
export function variables(value) {
  return [...new Set(value.match(/\{\s*\$[a-zA-Z0-9_-]+\s*\}/g) || [])]
    .map((v) => v.replace(/\s+/g, ""))
    .sort();
}

const SHORT_KEY = /(-btn|-button|-menu|-label|-title)$/;

/** Length of the longest text a value can show: each select block counts as its longest variant. */
function shownLength(value) {
  return value
    .replace(/\{\s*\$[\w-]+\s*->([\s\S]*?)\n\s*\}/g, (_, body) =>
      [...body.matchAll(/^\s*\*?\[[\w-]+\]\s?(.*)$/gm)].reduce(
        (longest, m) => (m[1].length > longest.length ? m[1] : longest),
        "",
      ),
    )
    .trim().length;
}

/** Problems a reviewer should see next to a translation. */
export function issues(key, english, translation) {
  if (!translation.trim()) return ["Empty translation."];
  const out = [];
  const en = variables(english);
  const tr = variables(translation);
  const lost = en.filter((v) => !tr.includes(v));
  const added = tr.filter((v) => !en.includes(v));
  if (lost.length)
    out.push(
      `Missing placeholder ${lost.join(", ")}: copy it exactly as in the English.`,
    );
  if (added.length)
    out.push(
      `Unknown placeholder ${added.join(", ")}: placeholders must match the English.`,
    );
  if (/\*\[/.test(english) && !/\*\[/.test(translation))
    out.push("The default variant (the line starting with *[) is missing.");
  const open = (translation.match(/\{/g) || []).length;
  const close = (translation.match(/\}/g) || []).length;
  if (open !== close) out.push("Unbalanced { and }.");
  if (
    SHORT_KEY.test(key) &&
    shownLength(translation) > shownLength(english) * 1.4 + 6
  )
    out.push(
      "Much longer than the English: this is a button, menu or title, so it may not fit.",
    );
  return out;
}

/** Hidden line in a review PR's description listing the messages it changes or approves. */
export const reviewMarker = (lang, keys) =>
  `<!-- translation-review ${lang}: ${keys.join(" ")} -->`;

/** The message keys a review PR's description lists for this language. */
export function markerKeys(body, lang) {
  const line = `<!-- translation-review ${lang}: `;
  const start = (body || "").indexOf(line);
  if (start < 0) return [];
  const end = body.indexOf(" -->", start);
  return body
    .slice(start + line.length, end < 0 ? undefined : end)
    .split(" ")
    .filter((k) => /^[a-zA-Z][a-zA-Z0-9_-]*$/.test(k));
}

/** FNV-1a over English + translation, so the page and the Worker agree on what was reviewed. */
export function reviewHash(english, translation) {
  let h = 0x811c9dc5;
  for (const ch of `${english}\u0000${translation}`) {
    h ^= ch.codePointAt(0);
    h = Math.imul(h, 0x01000193) >>> 0;
  }
  return h.toString(16).padStart(8, "0");
}

const escapeRe = (s) => s.replace(/[.*+?^${}()|[\]\\]/g, "\\$&");

/**
 * Zotero interface words in an English message, each with Zotero's official
 * translation and whether the translation uses it.
 * @param {{terms: Array<{id: string, en: string, match: string, caseSensitive?: boolean, official: Record<string, string>, forms?: Record<string, string>}>}} glossary
 *   docs/translate/zotero-terms.json
 * @returns {Array<{id: string, en: string, official: string, used: boolean}>}
 */
export function zoteroTerms(glossary, lang, english, translation) {
  const out = [];
  for (const t of glossary.terms) {
    const official = t.official[lang];
    if (!official) continue;
    if (!new RegExp(t.match, t.caseSensitive ? "u" : "iu").test(english))
      continue;
    const forms = new RegExp(t.forms?.[lang] ?? escapeRe(official), "iu");
    out.push({ id: t.id, en: t.en, official, used: forms.test(translation) });
  }
  return out;
}

/**
 * True when both texts are nothing but Zotero's own words (plus punctuation and
 * placeholders), e.g. "Library:" → "Bibliothek:". Such a message is taken from
 * Zotero, so it needs no validator. Plural blocks never count.
 */
export function zoteroOnly(glossary, lang, english, translation) {
  if (english.includes("->") || translation.includes("->")) return false;
  const terms = glossary.terms.filter(
    (t) =>
      t.official[lang] &&
      new RegExp(t.match, t.caseSensitive ? "u" : "iu").test(english),
  );
  if (!terms.length) return false;
  if (zoteroTerms(glossary, lang, english, translation).some((t) => !t.used))
    return false;
  const letters = (s) => s.replace(/\{[^}]*\}/g, "").replace(/[^\p{L}]/gu, "");
  let en = english;
  let tr = translation;
  for (const t of terms) {
    en = en.replace(new RegExp(t.match, t.caseSensitive ? "gu" : "giu"), "");
    tr = tr.replace(new RegExp(escapeRe(t.official[lang]), "giu"), "");
  }
  for (const t of terms)
    if (t.forms?.[lang]) tr = tr.replace(new RegExp(t.forms[lang], "giu"), "");
  return !letters(en) && !letters(tr);
}
