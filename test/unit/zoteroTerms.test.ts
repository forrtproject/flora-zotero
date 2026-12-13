import { assert } from "chai";
import { readFileSync } from "fs";
import { join } from "path";
import { parse, zoteroTerms } from "../../docs/translate/ftl.js";

const glossary = JSON.parse(
  readFileSync(
    join(__dirname, "../../docs/translate/zotero-terms.json"),
    "utf-8",
  ),
);
const read = (lang: string) =>
  parse(
    readFileSync(
      join(__dirname, "../../addon/locale", lang, "replication-checker.ftl"),
      "utf-8",
    ),
  );

describe("Zotero terms in translations", function () {
  it("every locale uses Zotero's official word for Zotero's own interface terms", function () {
    const en = read("en-US");
    const misses: string[] = [];
    for (const lang of Object.keys(glossary.zoteroLocales)) {
      const tr = read(lang);
      for (const [key, { value }] of en) {
        const text = tr.get(key)?.value;
        if (text == null) continue;
        for (const t of zoteroTerms(glossary, lang, value, text))
          if (!t.used) misses.push(`${lang} ${key}: ${t.en} → ${t.official}`);
      }
    }
    assert.deepEqual(misses, []);
  });

  it("flags a translation that uses another word", function () {
    const [t] = zoteroTerms(
      glossary,
      "de",
      "Scan the current collection",
      "Den aktuellen Ordner scannen",
    );
    assert.deepInclude(t, { id: "collection", official: "Sammlungen" });
    assert.isFalse(t.used);
  });

  it("does not treat FLoRA's name as Zotero's library", function () {
    const ids = zoteroTerms(
      glossary,
      "de",
      "FORRT's Library of Reproduction and Replication Attempts",
      "FORRT Library of Reproduction and Replication Attempts",
    ).map((t: { id: string }) => t.id);
    assert.notInclude(ids, "library");
  });
});
