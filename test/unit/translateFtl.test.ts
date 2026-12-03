import { assert } from "chai";
import { readdirSync, readFileSync } from "fs";
import { join } from "path";
import {
  apply,
  issues,
  markerKeys,
  parse,
  reviewHash,
  reviewMarker,
  variables,
} from "../../docs/translate/ftl.js";

const LOCALES = join(__dirname, "../../addon/locale");
const read = (lang: string) =>
  readFileSync(join(LOCALES, lang, "replication-checker.ftl"), "utf-8");

describe("translation review FTL helpers", function () {
  it("rewriting every message with its own value leaves each locale file unchanged", function () {
    for (const lang of readdirSync(LOCALES).filter((d) => !d.includes("."))) {
      const text = read(lang);
      const edits = Object.fromEntries(
        [...parse(text)].map(([k, m]) => [k, m.value]),
      );
      assert.equal(apply(text, edits), text, lang);
    }
  });

  it("editing every message re-parses to the edited values in the same order", function () {
    for (const lang of readdirSync(LOCALES).filter((d) => !d.includes("."))) {
      const before = parse(read(lang));
      const edits = Object.fromEntries(
        [...before].map(([k, m]) => [k, `${m.value} edited`]),
      );
      const after = parse(apply(read(lang), edits));
      assert.deepEqual(
        [...after].map(([k, m]) => [k, m.value]),
        Object.entries(edits),
        lang,
      );
    }
  });

  it("parses every English key", function () {
    const keys = read("en-US").match(/^[a-zA-Z][a-zA-Z0-9_-]*(?=\s*=)/gm)!;
    assert.deepEqual([...parse(read("en-US")).keys()], keys);
  });

  it("reads multi-line and select values without the indent, and their section", function () {
    const m = parse(read("en-US")).get(
      "replication-checker-progress-match-count",
    )!;
    assert.equal(m.section, "Progress Messages");
    assert.match(m.value, /^\{ \$count ->\n {4}\[one\]/);
    assert.match(m.value, /\n {3}\*\[other\][^\n]*\n\}$/);
  });

  it("replaces one message, keeps the rest, and appends missing keys", function () {
    const text = "## A\na = one\nb =\n    two\n\n    lines\nc = three\n";
    const out = apply(text, { b: "new", a: "x\ny", z: "added" });
    assert.equal(
      out,
      "## A\na =\n    x\n    y\nb = new\nc = three\nz = added\n",
    );
  });

  it("keeps CRLF line endings", function () {
    assert.equal(apply("a = 1\r\nb = 2\r\n", { a: "3" }), "a = 3\r\nb = 2\r\n");
  });

  it("flags placeholder, variant and length problems", function () {
    assert.deepEqual(variables("{ $a } {$b} { $a }"), ["{$a}", "{$b}"]);
    assert.deepEqual(issues("k", "Hi { $n }", "Hallo { $n }"), []);
    assert.match(issues("k", "Hi { $n }", "Hallo")[0], /Missing placeholder/);
    assert.match(issues("k", "Hi", "Hallo { $x }")[0], /Unknown placeholder/);
    assert.match(
      issues("k", "{ $c ->\n *[other] x\n}", "{ $c ->\n [other] x\n}")[0],
      /default variant/,
    );
    assert.match(
      issues("x-btn", "Add", "Ajouter tous les originaux")[0],
      /may not fit/,
    );
    assert.deepEqual(issues("x-body", "Add", "Ajouter tous les originaux"), []);
  });

  it("round-trips the open-review marker and only for its own language", function () {
    const body = `${reviewMarker("pt-BR", ["a-b", "c"])}\n**Portuguese review**`;
    assert.deepEqual(markerKeys(body, "pt-BR"), ["a-b", "c"]);
    assert.deepEqual(markerKeys(body, "pt-PT"), []);
    assert.deepEqual(markerKeys(null, "de"), []);
    // Anything that is not a message key is dropped.
    assert.deepEqual(
      markerKeys('<!-- translation-review de: ok <script> x" -->', "de"),
      ["ok"],
    );
  });

  it("hashes English and translation together", function () {
    assert.equal(reviewHash("a", "b"), reviewHash("a", "b"));
    assert.notEqual(reviewHash("a", "b"), reviewHash("a", "c"));
    assert.notEqual(reviewHash("ab", ""), reviewHash("a", "b"));
  });
});
