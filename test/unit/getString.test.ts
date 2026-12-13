import { assert } from "chai";
import { readFileSync } from "fs";
import { join } from "path";
import { parse } from "../../docs/translate/ftl.js";
import { getString, pluralCategory } from "../../src/utils/strings";

const Z = (globalThis as any).Zotero;
const FSI = "⁨";
const PDI = "⁩";

/** Every message of a locale's FTL file, as the plugin sees it. */
function loadFtl(locale: string): Record<string, string> {
  const path = join(
    __dirname,
    `../../addon/locale/${locale}/replication-checker.ftl`,
  );
  const out: Record<string, string> = {};
  for (const [key, { value }] of parse(readFileSync(path, "utf-8")))
    out[key] = value;
  return out;
}

function useLocale(lang: string): void {
  Z.locale = lang;
  Z.ReplicationChecker = { data: { locale: { strings: loadFtl(lang), lang } } };
}

/** getString() without the bidi isolation marks, to compare wording. */
const plain = (key: string, params: Record<string, string | number>) =>
  getString(key, params).replace(/[⁨⁩]/g, "");

describe("getString", function () {
  after(function () {
    delete Z.ReplicationChecker;
    delete Z.locale;
  });

  it("uses CLDR plural categories", function () {
    assert.equal(pluralCategory(1, "en-US"), "one");
    assert.equal(pluralCategory(2, "en-US"), "other");
    assert.deepEqual(
      [0, 1, 2, 3, 10, 11, 99, 100, 102].map((n) => pluralCategory(n, "ar")),
      ["zero", "one", "two", "few", "few", "many", "many", "other", "other"],
    );
  });

  it("keeps English one/other selection", function () {
    useLocale("en-US");
    const key = "replication-checker-ban-success";
    assert.equal(
      plain(key, { count: 1 }),
      "Successfully banned 1 replication.",
    );
    assert.equal(
      plain(key, { count: 0 }),
      "Successfully banned 0 replications.",
    );
    assert.equal(
      plain(key, { count: 2 }),
      "Successfully banned 2 replications.",
    );
  });

  it("picks every Arabic plural form", function () {
    useLocale("ar");
    const key = "onboarding-features-languages-title";
    assert.equal(plain(key, { languageCount: 2 }), "لغتان");
    assert.equal(plain(key, { languageCount: 9 }), "9 لغات");
    assert.equal(plain(key, { languageCount: 12 }), "12 لغة");
    const found = "replication-checker-progress-match-count";
    assert.equal(
      plain(found, { count: 0 }),
      "لم يُعثر على عناصر لها دراسات تكرار",
    );
    assert.equal(
      plain(found, { count: 11 }),
      "عُثر على 11 عنصراً لها دراسات تكرار",
    );
    assert.equal(
      plain(found, { count: 100 }),
      "عُثر على 100 عنصر لها دراسات تكرار",
    );
  });

  it("resolves several select blocks in one message", function () {
    useLocale("ar");
    assert.equal(
      plain("replication-checker-notif-replication-mixed", {
        newCount: 2,
        existingCount: 5,
        folderName: "Replications",
      }),
      "أُضيفت دراستا تكرار جديدتان إلى «Replications»، وحُدّثت فيها 5 دراسات تكرار موجودة.",
    );
  });

  it("every Arabic plural variant resolves without leftover syntax", function () {
    useLocale("ar");
    const strings = Z.ReplicationChecker.data.locale.strings;
    const params: Record<string, number | string> = {};
    for (const value of Object.values<string>(strings))
      for (const [, name] of value.matchAll(/\{\s*\$([\w-]+)/g))
        params[name] = 0;
    for (const n of [0, 1, 2, 3, 11, 100]) {
      for (const name of Object.keys(params)) params[name] = n;
      for (const key of Object.keys(strings)) {
        const out = plain(key, params);
        assert.notMatch(out, /[{}]|\*?\[\w+\]/, `${key} with ${n}`);
      }
    }
  });

  it("isolates inserted values, except inside HTML tags", function () {
    useLocale("ar");
    assert.equal(
      getString("replication-checker-add-original-success", {
        title: "Is it real?",
        folderName: "Originals",
      }),
      `تمت إضافة «${FSI}Is it real?${PDI}» إلى «${FSI}Originals${PDI}».`,
    );
    const html = getString("replication-checker-note-feedback", {
      url: "https://example.org/form",
    });
    assert.include(html, '<a href="https://example.org/form"');
  });
});
