// Translation review page. Reads the locale files straight from GitHub, keeps
// the reviewer's work in localStorage, and sends it to the Worker in
// site/translation-review-worker, which opens a pull request.
/* global document, window, location, history, navigator, localStorage, fetch, Blob, URL, URLSearchParams, setTimeout, alert */
import {
  apply,
  issues,
  markerKeys,
  parse,
  reviewHash,
  zoteroOnly,
  zoteroTerms,
} from "./ftl.js";

// The Worker in site/translation-review-worker and its Turnstile widget (see the
// Worker's README). With RELAY empty the page offers Download only.
const RELAY =
  "https://flora-zotero-translation-review.translation-feedback-worker.workers.dev";
const TURNSTILE_SITEKEY = "0x4AAAAAAGpSWzvBXzKYt0vN";

const LANGUAGES = {
  ar: "العربية (Arabic)",
  de: "Deutsch (German)",
  es: "Español (Spanish)",
  fr: "Français (French)",
  ko: "한국어 (Korean)",
  "pt-BR": "Português do Brasil (Portuguese, Brazil)",
  "pt-PT": "Português europeu (Portuguese, Portugal)",
  "zh-CN": "简体中文 (Chinese, Simplified)",
};
const RTL = new Set(["ar"]);
const EMAIL = /^[^\s@]+@[^\s@]+\.[^\s@]+$/; // same check as the Worker
// The Worker also checks the iD's check digit.
const ORCID =
  /^(https?:\/\/)?(www\.)?(orcid\.org\/)?\d{4}-\d{4}-\d{4}-\d{3}[\dXx]$/i;
// Served from the repo root locally, read the working tree; on the site read
// main, so reviewers always see the latest files.
const LOCAL = ["localhost", "127.0.0.1"].includes(location.hostname);
const SRC = LOCAL
  ? "../.."
  : "https://raw.githubusercontent.com/forrtproject/flora-zotero/main";
const ftlUrl = (code) => `${SRC}/addon/locale/${code}/replication-checker.ftl`;
const REVIEWED_URL = `${SRC}/docs/translate/reviewed.json`;
const TERMS_URL = `${SRC}/docs/translate/zotero-terms.json`;
const REPO = "forrtproject/flora-zotero";
// shortcut: unauthenticated GitHub API, 60 requests an hour per visitor and
// only the 100 newest open PRs; the page works without it, just without the
// "In open review" marks.
const PULLS_URL = `https://api.github.com/repos/${REPO}/pulls?state=open&per_page=100`;

const $ = (id) => document.getElementById(id);
const el = (tag, cls, text) => {
  const e = document.createElement(tag);
  if (cls) e.className = cls;
  if (text != null) e.textContent = text;
  return e;
};

let lang = "";
let en = new Map();
// The left column's language. English stays the source of truth for checks.
let refCode = "en-US";
let ref = new Map();
let tr = new Map();
let trText = "";
let reviewed = {};
/** docs/translate/zotero-terms.json: Zotero's own words and their official translations. */
let glossary = { terms: [] };
/** key -> { message, source, approved, note? }: unsent work, also what /review takes. */
let work = {};
/** key -> { number, url } of an open review PR that already covers it. */
let pending = new Map();
const inOpenReview = (key) => !work[key] && pending.has(key);

async function loadPending() {
  pending = new Map();
  try {
    const pulls = await (await fetch(PULLS_URL)).json();
    for (const p of pulls) {
      // Only branches the Worker pushes to this repo, not forks.
      if (p.head?.repo?.full_name !== REPO) continue;
      if (!p.head.ref.startsWith(`translation-reviews/${lang}-`)) continue;
      for (const k of markerKeys(p.body, lang))
        pending.set(k, { number: p.number, url: p.html_url });
    }
  } catch {
    /* offline or rate-limited: show no "In open review" marks */
  }
}

const storeKey = () => `flora-translate:${lang}`;
function save() {
  try {
    localStorage.setItem(storeKey(), JSON.stringify(work));
  } catch {
    /* private mode: work lasts for this visit only */
  }
  updateCounts();
}

const onMain = (key) => tr.get(key)?.value;
const reviewedOnMain = (key) =>
  onMain(key) != null &&
  reviewed[key] === reviewHash(en.get(key).value, onMain(key));
const current = (key) => work[key]?.message ?? onMain(key) ?? "";
// Nothing but Zotero's own words: taken from Zotero, so no validator needed.
const fromZotero = (key) =>
  zoteroOnly(glossary, lang, en.get(key).value, current(key));
const isReviewed = (key) =>
  (work[key] ? work[key].approved : reviewedOnMain(key)) || fromZotero(key);
const termsOf = (key) =>
  zoteroTerms(glossary, lang, en.get(key).value, current(key));
const problemsOf = (key) => [
  ...issues(key, en.get(key).value, current(key)),
  ...termsOf(key)
    .filter((t) => !t.used)
    .map(
      (t) =>
        `Zotero calls "${t.en}" “${t.official}” in ${LANGUAGES[lang]}. Please use Zotero's word, so the plugin matches Zotero.`,
    ),
];

function matches(key) {
  if ($("todo-only").checked && (isReviewed(key) || inOpenReview(key)))
    return false;
  const part = $("part").value;
  if (part && en.get(key).section !== part) return false;
  const q = $("search").value.trim().toLowerCase();
  const text = [key, en.get(key).value, ref.get(key)?.value ?? "", current(key)]
    .join("\n")
    .toLowerCase();
  return !q || text.includes(q);
}

function setWork(key, patch) {
  const w = {
    message: onMain(key) ?? "",
    source: en.get(key).value,
    approved: reviewedOnMain(key),
    ...work[key],
    ...patch,
  };
  // Back to exactly what main has: nothing to send.
  const same =
    w.message.trim() === (onMain(key) ?? "") &&
    !w.note?.trim() &&
    w.approved === reviewedOnMain(key);
  if (same) delete work[key];
  else work[key] = w;
  save();
}

function card(key) {
  const c = el("article", "card");
  const head = el("div", "card-head");
  const status = el("span", "status");
  head.append(el("code", "key", key), status);

  const left = el("div", "col");
  const english = en.get(key).value;
  const other = refCode === "en-US" ? null : ref.get(key)?.value;
  if (other != null) {
    const pre = el("pre", "english", other);
    pre.lang = refCode;
    pre.dir = RTL.has(refCode) ? "rtl" : "ltr";
    left.append(
      el("span", "label", LANGUAGES[refCode]),
      pre,
      el("span", "label source-label", "English (source)"),
      el("pre", "english source", english),
    );
  } else {
    const note = refCode === "en-US" ? "" : ` (not in ${LANGUAGES[refCode]})`;
    left.append(
      el("span", "label", `English${note}`),
      el("pre", "english", english),
    );
  }
  const right = el("label", "col");
  const area = el("textarea", "translation");
  area.value = current(key);
  area.lang = lang;
  area.dir = RTL.has(lang) ? "rtl" : "ltr";
  const size = () =>
    (area.rows = Math.max(2, area.value.split("\n").length + 1));
  size();
  right.append(el("span", "label", LANGUAGES[lang]), area);
  const cols = el("div", "cols");
  cols.append(left, right);

  const problems = el("ul", "problems");
  const terms = el("p", "terms");
  const ok = el("input");
  ok.type = "checkbox";
  const okLabel = el("label", "ok");
  okLabel.append(ok, " Looks good");
  const noteBtn = el("button", "linkish", "Add a note");
  noteBtn.type = "button";
  const undo = el("button", "linkish", "Undo my changes");
  undo.type = "button";
  const actions = el("div", "card-actions");
  actions.append(okLabel, noteBtn, undo);
  const note = el("textarea", "note");
  note.placeholder = "A question or comment for the team about this message";
  note.rows = 2;
  note.value = work[key]?.note ?? "";
  note.hidden = !note.value;
  c.append(head, cols, terms, problems, actions, note);

  const refresh = () => {
    const open = inOpenReview(key) && !isReviewed(key);
    if (open) {
      const { number, url } = pending.get(key);
      const link = el("a", null, `In open review #${number}`);
      link.href = url;
      link.target = "_blank";
      link.rel = "noopener";
      status.replaceChildren(link);
    } else
      status.textContent =
        onMain(key) == null && !work[key]
          ? "Not translated yet"
          : fromZotero(key)
            ? "Zotero's words, no review needed"
            : isReviewed(key)
              ? "Reviewed"
              : work[key] && work[key].message.trim() !== (onMain(key) ?? "")
                ? "Edited, not approved"
                : "Needs review";
    status.dataset.state = open ? "pending" : isReviewed(key) ? "ok" : "todo";
    ok.checked = isReviewed(key);
    ok.disabled = fromZotero(key);
    undo.hidden = !work[key];
    problems.replaceChildren(...problemsOf(key).map((p) => el("li", null, p)));
    const fixed = termsOf(key).filter((t) => t.used);
    terms.hidden = !fixed.length;
    terms.replaceChildren(
      "Zotero's own words, as Zotero translates them (no need to check): ",
      ...fixed.flatMap((t, i) => [
        i ? ", " : "",
        `${t.en} → `,
        Object.assign(el("span", null, t.official), { lang }),
      ]),
    );
  };
  area.addEventListener("input", () => {
    size();
    setWork(key, { message: area.value, approved: false });
    refresh();
  });
  ok.addEventListener("change", () => {
    setWork(key, { message: area.value, approved: ok.checked });
    refresh();
  });
  noteBtn.addEventListener("click", () => {
    note.hidden = false;
    note.focus();
  });
  note.addEventListener("input", () => setWork(key, { note: note.value }));
  undo.addEventListener("click", () => {
    delete work[key];
    save();
    area.value = current(key);
    size();
    note.value = "";
    note.hidden = true;
    refresh();
  });
  refresh();
  return c;
}

function render() {
  const keys = [...en.keys()].filter(matches);
  $("list").replaceChildren(
    ...(keys.length
      ? keys.map(card)
      : [el("p", "empty", "Nothing to show here. Try clearing the filters.")]),
  );
  updateCounts();
}

function updateCounts() {
  const keys = [...en.keys()];
  const done = keys.filter(isReviewed).length;
  const waiting = keys.filter((k) => !isReviewed(k) && inOpenReview(k)).length;
  $("progress").textContent =
    `${done} of ${keys.length} messages reviewed in ${LANGUAGES[lang]}.` +
    (waiting ? ` ${waiting} more are in open review pull requests.` : "");
  $("todo-count").textContent = `(${keys.length - done - waiting})`;
  const n = Object.keys(work).length;
  $("pending").textContent = n
    ? `${n} unsent change${n === 1 ? "" : "s"}`
    : "Nothing to send yet";
  $("send").disabled = !n;
  $("download").disabled = !n;
}

async function get(url) {
  const res = await fetch(url, { cache: "no-cache" });
  if (!res.ok) throw new Error(`${url}: ${res.status}`);
  return res.text();
}

async function loadRef(code) {
  refCode = code;
  ref = code === "en-US" ? new Map() : parse(await get(ftlUrl(code)));
}

function setUrl() {
  const q = new URLSearchParams({ lang });
  if (refCode !== "en-US") q.set("ref", refCode);
  history.replaceState(null, "", `?${q}`);
}

async function load(code) {
  lang = code;
  $("list").replaceChildren(el("p", "empty", "Loading…"));
  try {
    const [enText, text, rev, terms] = await Promise.all([
      get(ftlUrl("en-US")),
      get(ftlUrl(lang)),
      get(REVIEWED_URL),
      get(TERMS_URL),
      loadRef(refCode),
      loadPending(),
    ]);
    en = parse(enText);
    tr = parse(text);
    trText = text;
    reviewed = JSON.parse(rev)[lang] ?? {};
    glossary = JSON.parse(terms);
  } catch (err) {
    $("list").replaceChildren(
      el(
        "p",
        "empty",
        `Could not load the translations (${err.message}). Please reload.`,
      ),
    );
    return;
  }
  try {
    work = JSON.parse(localStorage.getItem(storeKey()) || "{}");
  } catch {
    work = {};
  }
  for (const key of Object.keys(work)) if (!en.has(key)) delete work[key];
  const parts = [...new Set([...en.values()].map((m) => m.section))];
  const all = el("option", null, "All parts");
  all.value = "";
  $("part").replaceChildren(all, ...parts.map((p) => el("option", null, p)));
  setUrl();
  render();
}

// ── Download and send ───────────────────────────────────────────────────────

function download() {
  const edits = Object.fromEntries(
    Object.entries(work).map(([k, w]) => [k, w.message]),
  );
  const blob = new Blob([apply(trText, edits)], { type: "text/plain" });
  const a = el("a");
  a.href = URL.createObjectURL(blob);
  a.download = `replication-checker.${lang}.ftl`;
  a.click();
  setTimeout(() => URL.revokeObjectURL(a.href), 1000);
}

let token = "";
let widget = null;
function loadTurnstile() {
  if (window.turnstile) return Promise.resolve();
  return new Promise((resolve, reject) => {
    const s = el("script");
    s.src =
      "https://challenges.cloudflare.com/turnstile/v0/api.js?render=explicit";
    s.onload = resolve;
    s.onerror = reject;
    document.head.append(s);
  });
}

function showError(text) {
  $("send-error").hidden = !text;
  $("send-error").textContent = text;
}

async function openSend() {
  const rows = Object.entries(work);
  const edited = rows.filter(
    ([k, w]) => w.message.trim() !== (onMain(k) ?? ""),
  ).length;
  const approved = rows.filter(([, w]) => w.approved).length;
  $("send-summary").textContent =
    `${edited} edited, ${approved} approved. The team checks and merges the pull request.`;
  $("send-name").value ||= localStorage.getItem("flora-translate:name") ?? "";
  $("send-email").value ||= localStorage.getItem("flora-translate:email") ?? "";
  $("send-orcid").value ||= localStorage.getItem("flora-translate:orcid") ?? "";
  $("send-form").hidden = false;
  $("send-done").hidden = true;
  showError("");
  $("send-dialog").showModal();
  try {
    await loadTurnstile();
    widget ??= window.turnstile.render("#send-turnstile", {
      sitekey: TURNSTILE_SITEKEY,
      callback: (t) => (token = t),
      "expired-callback": () => (token = ""),
    });
  } catch {
    showError(
      "The spam check could not load. Use Download instead, or try again later.",
    );
  }
}

async function submit(event) {
  event.preventDefault();
  const name = $("send-name").value.trim();
  if (!name) return showError("Please enter your name.");
  const email = $("send-email").value.trim();
  if (!EMAIL.test(email))
    return showError("Please enter a valid email address so we can reach you.");
  const orcid = $("send-orcid").value.trim();
  if (!ORCID.test(orcid))
    return showError("Please enter your ORCID iD, like 0000-0002-1825-0097.");
  if (!token)
    return showError(
      "Please wait for the check that you are not a bot to finish.",
    );
  $("send-submit").disabled = true;
  showError("");
  try {
    const res = await fetch(`${RELAY}/review`, {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({
        language: lang,
        name,
        email,
        orcid,
        message: $("send-message").value,
        website: $("send-website").value,
        turnstileToken: token,
        entries: work,
      }),
    });
    const data = await res.json().catch(() => ({}));
    if (!res.ok)
      throw new Error(
        data.error || "This could not be sent. Please try again.",
      );
    localStorage.setItem("flora-translate:name", name);
    localStorage.setItem("flora-translate:email", email);
    localStorage.setItem("flora-translate:orcid", orcid);
    work = {};
    save();
    $("send-link").href = data.url;
    $("send-link").textContent = data.url;
    $("send-message").value = "";
    $("send-form").hidden = true;
    $("send-done").hidden = false;
    render();
  } catch (err) {
    showError(err.message);
  } finally {
    $("send-submit").disabled = false;
    token = "";
    if (widget != null) window.turnstile?.reset(widget);
  }
}

// ── Start ───────────────────────────────────────────────────────────────────

for (const [code, name] of Object.entries(LANGUAGES)) {
  const o = el("option", null, name);
  o.value = code;
  $("lang").append(o);
}
for (const [code, name] of [
  ["en-US", "English"],
  ...Object.entries(LANGUAGES),
]) {
  const o = el("option", null, name);
  o.value = code;
  $("ref").append(o);
}
const askedRef = new URLSearchParams(location.search).get("ref");
refCode = askedRef in LANGUAGES ? askedRef : "en-US";
$("ref").value = refCode;
$("ref").addEventListener("change", async () => {
  try {
    await loadRef($("ref").value);
  } catch (err) {
    $("ref").value = refCode = "en-US";
    ref = new Map();
    alert(`Could not load that language (${err.message}).`);
  }
  setUrl();
  render();
});
const asked = new URLSearchParams(location.search).get("lang");
const browser = navigator.languages
  .flatMap((l) => [l, l.split("-")[0]])
  .find((l) => l in LANGUAGES);
$("lang").value = (asked in LANGUAGES && asked) || browser || "de";
$("lang").addEventListener("change", () => load($("lang").value));
for (const id of ["todo-only", "part"])
  $(id).addEventListener("change", render);
$("search").addEventListener("input", render);
$("download").addEventListener("click", download);
$("send").hidden = !RELAY;
$("send").addEventListener("click", openSend);
$("send-form").addEventListener("submit", submit);
$("send-cancel").addEventListener("click", () => $("send-dialog").close());
$("send-close").addEventListener("click", () => $("send-dialog").close());
load($("lang").value);
