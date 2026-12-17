import { assert } from "chai";
import { readFileSync } from "fs";
import { join } from "path";
import { markerKeys, parse, reviewHash } from "../../docs/translate/ftl.js";
import {
  buildChange,
  prBody,
  validate,
  type Review,
} from "../../site/translation-review-worker/src/index";

const root = join(__dirname, "../..");
const read = (p: string) => readFileSync(join(root, p), "utf-8");
const EN = read("addon/locale/en-US/replication-checker.ftl");
const DE = read("addon/locale/de/replication-checker.ftl");
const REVIEWED = read("docs/translate/reviewed.json");
const KEY = "replication-checker-tools-menu";
const en = parse(EN).get(KEY)!.value;

const review = (entries: Review["entries"]): Review => ({
  language: "de",
  name: "Ada",
  email: "ada@example.org",
  orcid: "0000-0002-1825-0097",
  message: "",
  turnstileToken: "t",
  entries,
});

describe("translation review worker", function () {
  it("validates input and rejects the honeypot and unknown languages", function () {
    const entry = { message: "x", source: en, approved: true };
    const base = {
      language: "de",
      name: "Ada",
      email: " ada@example.org ",
      orcid: "https://orcid.org/0000-0002-1825-0097",
      turnstileToken: "t",
      entries: { [KEY]: entry },
    };
    const ok = validate(base);
    assert.isTrue(ok.ok);
    assert.equal(ok.ok && ok.value.email, "ada@example.org");
    assert.isFalse(validate({ ...base, email: "" }).ok);
    assert.isFalse(validate({ ...base, email: "not-an-email" }).ok);
    assert.isFalse(validate({ ...base, email: "a`b@example.org" }).ok);
    assert.isFalse(validate({ ...base, email: undefined }).ok);
    assert.equal(ok.ok && ok.value.orcid, "0000-0002-1825-0097");
    assert.isTrue(validate({ ...base, orcid: "0000-0002-1694-233x" }).ok);
    assert.isFalse(validate({ ...base, orcid: "0000-0002-1825-0098" }).ok);
    assert.isFalse(validate({ ...base, orcid: "0000-0002-1825" }).ok);
    assert.isFalse(validate({ ...base, orcid: undefined }).ok);
    assert.isFalse(validate({ ...base, website: "spam" }).ok);
    assert.isFalse(validate({ ...base, language: "xx" }).ok);
    assert.isFalse(validate({ ...base, entries: { "bad key!": entry } }).ok);
    assert.isFalse(validate({ ...base, entries: {} }).ok);
  });

  it("edits the FTL, marks the message reviewed and touches nothing else", function () {
    const c = buildChange(
      review({ [KEY]: { message: "Neu", source: en, approved: true } }),
      EN,
      DE,
      REVIEWED,
    );
    assert.equal(parse(c.ftl).get(KEY)!.value, "Neu");
    const old = DE.split("\n");
    assert.equal(c.ftl.split("\n").filter((l, i) => l !== old[i]).length, 1);
    assert.equal(JSON.parse(c.reviewed).de[KEY], reviewHash(en, "Neu"));
    assert.deepEqual(c.approved, [KEY]);
  });

  it("approving an already-reviewed, unchanged message changes nothing", function () {
    const current = parse(DE).get(KEY)!.value;
    const c = buildChange(
      review({ [KEY]: { message: current, source: en, approved: true } }),
      EN,
      DE,
      REVIEWED,
    );
    assert.equal(c.ftl, DE);
    assert.equal(c.reviewed, REVIEWED);
    assert.deepEqual([c.edited, c.approved], [[], []]);
  });

  it("keeps an edit but does not mark it reviewed when the English changed", function () {
    const c = buildChange(
      review({ [KEY]: { message: "Neu", source: "old", approved: true } }),
      EN,
      DE,
      REVIEWED,
    );
    assert.equal(parse(c.ftl).get(KEY)!.value, "Neu");
    assert.deepEqual(c.stale, [KEY]);
    assert.deepEqual(c.approved, []);
  });

  it("neutralises mentions in the PR body", function () {
    const r = {
      ...review({
        [KEY]: {
          message: "@team",
          source: en,
          approved: false,
          note: "ping @someone #12",
        },
      }),
      name: "@ada",
    };
    const body = prBody(r, buildChange(r, EN, DE, REVIEWED), "https://x/");
    assert.notMatch(body, /@(ada|team|someone)/);
    assert.notMatch(body, /#12/);
    assert.include(body, "(`ada@example.org`, "); // in code, so no mention
    assert.include(
      body,
      "ORCID [0000-0002-1825-0097](https://orcid.org/0000-0002-1825-0097)",
    );
  });

  it("lists edited and approved messages in the PR's hidden marker", function () {
    const r = review({
      [KEY]: { message: "Neu", source: en, approved: true },
    });
    const body = prBody(r, buildChange(r, EN, DE, REVIEWED), "https://x/");
    assert.deepEqual(markerKeys(body, "de"), [KEY]);
  });
});
