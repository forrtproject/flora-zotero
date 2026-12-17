// Relay behind the translation review page (docs/translate/). Turns a review
// into a pull request that updates addon/locale/<lang>/replication-checker.ftl
// and docs/translate/reviewed.json. Ported from forrt-ore's
// site/translation-feedback-worker (Keegan's), minus the issue-comment flow.
import {
  apply,
  parse,
  reviewHash,
  reviewMarker,
} from "../../../docs/translate/ftl.js";

export interface Env {
  ALLOWED_ORIGINS: string;
  GITHUB_REPO: string;
  GITHUB_APP_ID: string;
  GITHUB_APP_PRIVATE_KEY: string;
  TURNSTILE_SECRET: string;
  LIMITER?: {
    limit(options: { key: string }): Promise<{ success: boolean }>;
  };
}

// No backticks: the email is shown in inline code in the PR.
const EMAIL = /^[^\s@`]+@[^\s@`]+\.[^\s@`]+$/;

/** The bare ORCID iD (0000-0002-1825-0097), or null if it is not a valid one. */
export function orcid(input: string): string | null {
  const id = input
    .trim()
    .replace(/^(https?:\/\/)?(www\.)?orcid\.org\//i, "")
    .toUpperCase();
  if (!/^\d{4}-\d{4}-\d{4}-\d{3}[\dX]$/.test(id)) return null;
  // ISO 7064 mod 11-2 check digit, as ORCID defines it: catches typos.
  const digits = id.replace(/-/g, "");
  let total = 0;
  for (const d of digits.slice(0, 15)) total = (total + Number(d)) * 2;
  const check = (12 - (total % 11)) % 11;
  return digits[15] === (check === 10 ? "X" : String(check)) ? id : null;
}

export const LANGUAGES: Record<string, string> = {
  ar: "Arabic",
  de: "German",
  es: "Spanish",
  fr: "French",
  ko: "Korean",
  "pt-BR": "Portuguese (Brazil)",
  "pt-PT": "Portuguese (Portugal)",
  "zh-CN": "Chinese (Simplified)",
};

const BASE = "main";
const ftlPath = (lang: string) =>
  `addon/locale/${lang}/replication-checker.ftl`;
const REVIEWED_PATH = "docs/translate/reviewed.json";
const MAX_BYTES = 500_000;

export interface ReviewEntry {
  message: string;
  source: string;
  approved: boolean;
  note?: string;
}

export interface Review {
  language: string;
  name: string;
  email: string;
  orcid: string;
  message: string;
  turnstileToken: string;
  entries: Record<string, ReviewEntry>;
}

export function validate(
  input: unknown,
): { ok: true; value: Review } | { ok: false; error: string } {
  if (!input || typeof input !== "object")
    return { ok: false, error: "Invalid request." };
  const {
    language,
    name,
    email,
    orcid: orcidInput,
    message,
    website,
    turnstileToken,
    entries,
  } = input as Record<string, unknown>;
  if (typeof website === "string" && website.trim())
    return { ok: false, error: "Invalid request." };
  if (typeof language !== "string" || !Object.hasOwn(LANGUAGES, language))
    return { ok: false, error: "Choose a language." };
  if (typeof name !== "string" || !name.trim() || name.trim().length > 80)
    return { ok: false, error: "Enter your name (up to 80 characters)." };
  if (
    typeof email !== "string" ||
    email.trim().length > 254 ||
    !EMAIL.test(email.trim())
  )
    return { ok: false, error: "Enter a valid email address." };
  const id =
    typeof orcidInput === "string" && orcidInput.length <= 100
      ? orcid(orcidInput)
      : null;
  if (!id)
    return {
      ok: false,
      error: "Enter a valid ORCID iD, like 0000-0002-1825-0097.",
    };
  if (message != null && (typeof message !== "string" || message.length > 4000))
    return { ok: false, error: "Keep the message under 4,000 characters." };
  if (typeof turnstileToken !== "string" || !turnstileToken)
    return { ok: false, error: "Complete the check that you are not a bot." };
  if (!entries || typeof entries !== "object" || Array.isArray(entries))
    return { ok: false, error: "Your review is empty." };
  const clean: Record<string, ReviewEntry> = {};
  for (const [id, e] of Object.entries(entries as Record<string, unknown>)) {
    const v = e as Record<string, unknown> | null;
    const ok =
      /^[a-zA-Z][a-zA-Z0-9_-]{0,159}$/.test(id) &&
      v &&
      typeof v.message === "string" &&
      typeof v.source === "string" &&
      v.message.length <= 6000 &&
      v.source.length <= 6000 &&
      typeof v.approved === "boolean" &&
      (v.note == null || (typeof v.note === "string" && v.note.length <= 2000));
    if (!ok)
      return {
        ok: false,
        error:
          "Your review contains an entry that could not be read. Reload the page and try again.",
      };
    clean[id] = {
      message: v.message as string,
      source: v.source as string,
      approved: v.approved as boolean,
      ...(typeof v.note === "string" && v.note.trim()
        ? { note: v.note.trim() }
        : {}),
    };
  }
  const count = Object.keys(clean).length;
  if (!count) return { ok: false, error: "Your review is empty." };
  if (count > 1000)
    return { ok: false, error: "Your review is too large to send." };
  return {
    ok: true,
    value: {
      language,
      name: name.trim(),
      email: email.trim(),
      orcid: id,
      message: typeof message === "string" ? message.trim() : "",
      turnstileToken,
      entries: clean,
    },
  };
}

export interface Change {
  ftl: string;
  reviewed: string;
  edited: { key: string; before: string; after: string }[];
  approved: string[];
  stale: string[];
  notes: { key: string; note: string }[];
}

const norm = (s: string) => s.replace(/\r\n?/g, "\n").trim();

/** Apply a review to the current files. Pure, so it is unit-tested. */
export function buildChange(
  review: Review,
  englishText: string,
  ftlText: string,
  reviewedText: string,
): Change {
  const en = parse(englishText);
  const current = parse(ftlText);
  const reviewedAll = JSON.parse(reviewedText) as Record<
    string,
    Record<string, string>
  >;
  const reviewed = (reviewedAll[review.language] ??= {});
  const edits: Record<string, string> = {};
  const change: Change = {
    ftl: "",
    reviewed: "",
    edited: [],
    approved: [],
    stale: [],
    notes: [],
  };
  for (const [key, e] of Object.entries(review.entries)) {
    const english = en.get(key)?.value;
    if (english === undefined) continue; // key was removed since the page loaded
    // The English changed after the reviewer read it: keep their wording, but
    // don't mark it reviewed.
    const stale = english !== norm(e.source);
    if (stale) change.stale.push(key);
    const after = norm(e.message);
    const before = current.get(key)?.value ?? "";
    if (after && after !== before) {
      edits[key] = after;
      change.edited.push({ key, before, after });
    }
    if (e.approved && !stale && after) {
      const hash = reviewHash(english, after);
      if (reviewed[key] !== hash) {
        reviewed[key] = hash;
        change.approved.push(key);
      }
    }
    if (e.note) change.notes.push({ key, note: e.note });
  }
  change.ftl = apply(ftlText, edits);
  change.reviewed = `${JSON.stringify(reviewedAll, null, 2)}\n`;
  return change;
}

const ZWSP = "​";

export function neutralize(text: string): string {
  return text
    .replace(/\r\n?/g, "\n")
    .replace(/&/g, "&amp;")
    .replace(/</g, "&lt;")
    .replace(/>/g, "&gt;")
    .replace(/@(?=[A-Za-z0-9])/g, `@${ZWSP}`)
    .replace(/#(?=\d)/g, `#${ZWSP}`)
    .replace(/\b(GH)-(?=\d)/gi, `$1-${ZWSP}`)
    .replace(/!\[/g, `!${ZWSP}[`);
}

export function plainName(name: string): string {
  return neutralize(name.replace(/\s+/g, " ")).replace(
    /[*_`[\]\\|~]/g,
    (c) => `\\${c}`,
  );
}

// Fenced code shows text literally, so only fences and mentions need defusing.
const fence = (text: string) =>
  "```\n" +
  text
    .replace(/```/g, `\`${ZWSP}\`\``)
    .replace(/@(?=[A-Za-z0-9])/g, `@${ZWSP}`) +
  "\n```";
const BODY_BUDGET = 60_000;

export function prBody(
  review: Review,
  change: Change,
  pageUrl: string,
): string {
  const notes = change.notes.length
    ? `, ${change.notes.length} with notes`
    : "";
  // Lets the review page show these messages as "in open review" until merged.
  const touched = [
    ...new Set([...change.edited.map((e) => e.key), ...change.approved]),
  ];
  const parts = [
    reviewMarker(review.language, touched),
    `**${LANGUAGES[review.language]} review by ${plainName(review.name)}** (\`${review.email}\`, ORCID [${review.orcid}](https://orcid.org/${review.orcid})): ${change.edited.length} edited, ${change.approved.length} approved${notes}.`,
    `<sub>Sent from the [translation review page](${pageUrl}?lang=${review.language}). Check the placeholders before merging.</sub>`,
  ];
  if (review.message)
    parts.push(
      "",
      ...neutralize(review.message)
        .split("\n")
        .map((l) => `> ${l}`),
    );
  if (change.stale.length)
    parts.push(
      "",
      `⚠️ The English changed after the reviewer read ${change.stale.length} message(s), so these are not marked reviewed: ${change.stale.map((k) => `\`${k}\``).join(", ")}`,
    );
  let used = parts.join("\n").length;
  const section = (title: string, blocks: string[]) => {
    if (!blocks.length) return;
    const out = [`<details><summary>${title} (${blocks.length})</summary>`, ""];
    let shown = 0;
    for (const b of blocks) {
      if (used + b.length > BODY_BUDGET) break;
      out.push(b, "");
      used += b.length;
      shown++;
    }
    if (shown < blocks.length)
      out.push(`…and ${blocks.length - shown} more in the diff.`, "");
    parts.push("", ...out, "</details>");
  };
  section(
    "Edited translations",
    change.edited.map(
      (e) =>
        `\`${e.key}\`\n\nBefore:\n${fence(e.before)}\nAfter:\n${fence(e.after)}`,
    ),
  );
  section(
    "Notes from the reviewer",
    change.notes.map(
      (n) => `\`${n.key}\`: ${neutralize(n.note).replace(/\n/g, " ")}`,
    ),
  );
  return parts.join("\n");
}

// ── GitHub App auth (as in forrt-ore) ───────────────────────────────────────

function base64url(data: ArrayBuffer | Uint8Array | string): string {
  const bytes =
    typeof data === "string"
      ? new TextEncoder().encode(data)
      : new Uint8Array(data);
  let bin = "";
  for (const b of bytes) bin += String.fromCharCode(b);
  return btoa(bin).replace(/\+/g, "-").replace(/\//g, "_").replace(/=+$/, "");
}

function derLength(n: number): number[] {
  if (n < 0x80) return [n];
  const out: number[] = [];
  while (n > 0) {
    out.unshift(n & 0xff);
    n >>= 8;
  }
  return [0x80 | out.length, ...out];
}

// GitHub hands out PKCS#1 keys ("BEGIN RSA PRIVATE KEY"); WebCrypto only imports PKCS#8.
function pemToPkcs8(pem: string): Uint8Array<ArrayBuffer> {
  const body = pem.replace(/-----[^-]+-----/g, "").replace(/\s+/g, "");
  const der = Uint8Array.from(atob(body), (c) => c.charCodeAt(0));
  if (!/BEGIN RSA PRIVATE KEY/.test(pem)) return der;
  const algorithm = [
    0x30, 0x0d, 0x06, 0x09, 0x2a, 0x86, 0x48, 0x86, 0xf7, 0x0d, 0x01, 0x01,
    0x01, 0x05, 0x00,
  ];
  const octet = [0x04, ...derLength(der.length), ...der];
  const inner = [0x02, 0x01, 0x00, ...algorithm, ...octet];
  return Uint8Array.from([0x30, ...derLength(inner.length), ...inner]);
}

async function appJwt(appId: string, privateKeyPem: string): Promise<string> {
  const key = await crypto.subtle.importKey(
    "pkcs8",
    pemToPkcs8(privateKeyPem),
    { name: "RSASSA-PKCS1-v1_5", hash: "SHA-256" },
    false,
    ["sign"],
  );
  const iat = Math.floor(Date.now() / 1000) - 60;
  const head = base64url(JSON.stringify({ alg: "RS256", typ: "JWT" }));
  const claims = base64url(
    JSON.stringify({ iat, exp: iat + 540, iss: appId.trim() }),
  );
  const sig = await crypto.subtle.sign(
    "RSASSA-PKCS1-v1_5",
    key,
    new TextEncoder().encode(`${head}.${claims}`),
  );
  return `${head}.${claims}.${base64url(sig)}`;
}

const GITHUB_HEADERS = {
  Accept: "application/vnd.github+json",
  "X-GitHub-Api-Version": "2022-11-28",
  "User-Agent": "flora-zotero-translation-review",
};
let cachedToken: { token: string; expires: number } | null = null;

async function installationToken(env: Env): Promise<string> {
  if (cachedToken && cachedToken.expires - Date.now() > 120_000)
    return cachedToken.token;
  const jwt = await appJwt(env.GITHUB_APP_ID, env.GITHUB_APP_PRIVATE_KEY);
  const auth = { ...GITHUB_HEADERS, Authorization: `Bearer ${jwt}` };
  const inst = await fetch(
    `https://api.github.com/repos/${env.GITHUB_REPO}/installation`,
    { headers: auth },
  );
  if (!inst.ok)
    throw new Error(
      `installation lookup ${inst.status}: ${(await inst.text()).slice(0, 300)}`,
    );
  const { id } = (await inst.json()) as { id: number };
  const res = await fetch(
    `https://api.github.com/app/installations/${id}/access_tokens`,
    {
      method: "POST",
      headers: auth,
      body: JSON.stringify({
        repositories: [env.GITHUB_REPO.split("/")[1]],
        permissions: { contents: "write", pull_requests: "write" },
      }),
    },
  );
  if (!res.ok) throw new Error(`access token ${res.status}`);
  const data = (await res.json()) as { token: string; expires_at: string };
  cachedToken = { token: data.token, expires: Date.parse(data.expires_at) };
  return data.token;
}

async function turnstileOk(
  env: Env,
  token: string,
  ip: string | null,
): Promise<boolean> {
  const form = new FormData();
  form.append("secret", env.TURNSTILE_SECRET.trim());
  form.append("response", token);
  if (ip) form.append("remoteip", ip);
  const res = await fetch(
    "https://challenges.cloudflare.com/turnstile/v0/siteverify",
    { method: "POST", body: form },
  );
  // siteverify answers 400 with a JSON body when the secret itself is rejected.
  const data = (await res.json().catch(() => ({}))) as {
    success?: boolean;
    hostname?: string;
    "error-codes"?: string[];
  };
  if (data.success !== true)
    console.warn(
      `turnstile failed ${res.status}: ${data["error-codes"]?.join(",") || "no code"} host=${data.hostname ?? "?"}`,
    );
  return data.success === true;
}

// ── Opening the pull request ────────────────────────────────────────────────

async function openPullRequest(
  env: Env,
  review: Review,
  pageUrl: string,
): Promise<{ url: string } | { empty: true }> {
  const token = await installationToken(env);
  const headers = { ...GITHUB_HEADERS, Authorization: `Bearer ${token}` };
  const api = `https://api.github.com/repos/${env.GITHUB_REPO}`;
  const gh = async <T>(path: string, init?: RequestInit): Promise<T> => {
    const res = await fetch(`${api}${path}`, { headers, ...init });
    if (!res.ok)
      throw new Error(
        `${init?.method ?? "GET"} ${path} ${res.status}: ${(await res.text()).slice(0, 300)}`,
      );
    return (await res.json()) as T;
  };
  const raw = async (path: string, ref: string) => {
    const res = await fetch(`${api}/contents/${path}?ref=${ref}`, {
      headers: { ...headers, Accept: "application/vnd.github.raw" },
    });
    if (!res.ok) throw new Error(`read ${path} ${res.status}`);
    return res.text();
  };

  const head = (await gh<{ object: { sha: string } }>(`/git/ref/heads/${BASE}`))
    .object.sha;
  const [english, ftl, reviewed] = await Promise.all([
    raw(ftlPath("en-US"), head),
    raw(ftlPath(review.language), head),
    raw(REVIEWED_PATH, head),
  ]);
  const change = buildChange(review, english, ftl, reviewed);
  if (!change.edited.length && !change.approved.length && !change.notes.length)
    return { empty: true };

  const baseTree = (await gh<{ tree: { sha: string } }>(`/git/commits/${head}`))
    .tree.sha;
  const files = [
    ...(change.ftl !== ftl
      ? [{ path: ftlPath(review.language), content: change.ftl }]
      : []),
    ...(change.reviewed !== reviewed
      ? [{ path: REVIEWED_PATH, content: change.reviewed }]
      : []),
  ];
  // GitHub refuses a PR with no diff, so notes alone go nowhere: say so in the error.
  if (!files.length) return { empty: true };
  const tree = await gh<{ sha: string }>(`/git/trees`, {
    method: "POST",
    body: JSON.stringify({
      base_tree: baseTree,
      tree: files.map((f) => ({ ...f, mode: "100644", type: "blob" })),
    }),
  });
  const language = LANGUAGES[review.language];
  const who = review.name.replace(/\s+/g, " ").slice(0, 60);
  const title = `Translation review: ${language} (${who})`;
  const commit = await gh<{ sha: string }>(`/git/commits`, {
    method: "POST",
    body: JSON.stringify({
      message: `${title}\n\n${change.edited.length} edited, ${change.approved.length} approved.`,
      tree: tree.sha,
      parents: [head],
    }),
  });
  const stamp = new Date().toISOString().replace(/[:.]/g, "-");
  const branch = `translation-reviews/${review.language}-${stamp}`;
  await gh(`/git/refs`, {
    method: "POST",
    body: JSON.stringify({ ref: `refs/heads/${branch}`, sha: commit.sha }),
  });
  const pr = await gh<{ html_url: string; number: number }>(`/pulls`, {
    method: "POST",
    body: JSON.stringify({
      title,
      head: branch,
      base: BASE,
      body: prBody(review, change, pageUrl),
    }),
  });
  return { url: pr.html_url };
}

function json(body: unknown, status: number, origin: string | null): Response {
  const headers: Record<string, string> = {
    "Content-Type": "application/json",
  };
  if (origin) {
    headers["Access-Control-Allow-Origin"] = origin;
    headers.Vary = "Origin";
  }
  return new Response(JSON.stringify(body), { status, headers });
}

export default {
  async fetch(request: Request, env: Env): Promise<Response> {
    const origins = env.ALLOWED_ORIGINS.split(",").map((o) => o.trim());
    const origin = request.headers.get("Origin");
    const allowed = origin && origins.includes(origin) ? origin : null;
    const url = new URL(request.url);

    if (request.method === "OPTIONS") {
      if (!allowed) return new Response(null, { status: 403 });
      return new Response(null, {
        status: 204,
        headers: {
          "Access-Control-Allow-Origin": allowed,
          "Access-Control-Allow-Methods": "POST, OPTIONS",
          "Access-Control-Allow-Headers": "Content-Type",
          "Access-Control-Max-Age": "86400",
          Vary: "Origin",
        },
      });
    }
    if (url.pathname !== "/review" || request.method !== "POST")
      return json({ error: "Not found." }, 404, allowed);
    if (!allowed)
      return json({ error: "Not allowed from this site." }, 403, null);

    const ip = request.headers.get("CF-Connecting-IP");
    if (
      env.LIMITER &&
      !(await env.LIMITER.limit({ key: ip ?? "unknown" })).success
    )
      return json(
        {
          error:
            "Too many reviews at once. Please wait a minute and try again.",
        },
        429,
        allowed,
      );

    const text = await request.text();
    if (text.length > MAX_BYTES)
      return json(
        { error: "Your review is too large to send. Download it instead." },
        413,
        allowed,
      );
    let input: unknown;
    try {
      input = JSON.parse(text);
    } catch {
      return json({ error: "Invalid request." }, 400, allowed);
    }
    const checked = validate(input);
    if (!checked.ok) return json({ error: checked.error }, 400, allowed);
    if (!(await turnstileOk(env, checked.value.turnstileToken, ip)))
      return json(
        { error: "The check that you are not a bot failed. Please try again." },
        403,
        allowed,
      );

    try {
      const pageUrl = `${allowed}/flora-zotero/translate/`;
      const result = await openPullRequest(env, checked.value, pageUrl);
      if ("empty" in result)
        return json(
          {
            error:
              "Nothing to send: change or approve at least one translation that is not already reviewed (notes travel with those).",
          },
          400,
          allowed,
        );
      return json({ ok: true, url: result.url }, 201, allowed);
    } catch (err) {
      console.error((err as Error).message);
      return json(
        {
          error:
            "Your review could not be sent right now. Your work is still saved in this browser; try again later or use Download.",
        },
        502,
        allowed,
      );
    }
  },
};
