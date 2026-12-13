/* global process, console, URL */
// Checks that every locale file uses Zotero's official translations for
// Zotero's own interface words (docs/translate/zotero-terms.json).
//
//   node scripts/zotero-terms.mjs                 list messages that miss a term
//   node scripts/zotero-terms.mjs --zotero <dir>  also check the glossary's
//       `official` strings against a zotero/zotero checkout (chrome/locale)
import { readFileSync, readdirSync, statSync } from "node:fs";
import { join } from "node:path";
import { parse, zoteroTerms } from "../docs/translate/ftl.js";

const glossary = JSON.parse(
  readFileSync(new URL("../docs/translate/zotero-terms.json", import.meta.url)),
);
const ftl = (code) =>
  parse(
    readFileSync(
      new URL(
        `../addon/locale/${code}/replication-checker.ftl`,
        import.meta.url,
      ),
      "utf8",
    ),
  );

/** Every message key -> string in one Zotero locale folder (.properties, .dtd, .ftl attributes). */
function zoteroStrings(dir) {
  const out = new Map();
  const walk = (d) => {
    for (const name of readdirSync(d)) {
      const p = join(d, name);
      if (statSync(p).isDirectory()) walk(p);
      else if (name.endsWith(".properties")) {
        for (const m of readFileSync(p, "utf8").matchAll(
          /^\s*([\w.-]+)\s*=\s*(.*)$/gm,
        ))
          out.set(m[1], m[2].trim());
      } else if (name.endsWith(".dtd")) {
        for (const m of readFileSync(p, "utf8").matchAll(
          /<!ENTITY\s+([\w.-]+)\s+"([^"]*)"/g,
        ))
          out.set(m[1], m[2]);
      } else if (name.endsWith(".ftl")) {
        let id = null;
        for (const line of readFileSync(p, "utf8").split("\n")) {
          const msg = /^([\w-]+)\s*=\s*(.*)$/.exec(line);
          const attr = /^\s+\.(\w+)\s*=\s*(.*)$/.exec(line);
          if (msg) {
            id = msg[1];
            if (msg[2].trim()) out.set(id, msg[2].trim());
          } else if (attr && id) out.set(`${id}.${attr[1]}`, attr[2].trim());
        }
      }
    }
  };
  walk(dir);
  return out;
}

let problems = 0;
const zotero = process.argv.indexOf("--zotero");
if (zotero > 0) {
  const root = join(process.argv[zotero + 1], "chrome", "locale");
  for (const [code, folder] of Object.entries(glossary.zoteroLocales)) {
    const strings = zoteroStrings(join(root, folder));
    for (const t of glossary.terms) {
      const actual = strings.get(t.key);
      if (actual !== t.official[code]) {
        problems++;
        console.log(
          `${code} ${t.id}: glossary "${t.official[code]}", Zotero ${t.key} = "${actual}"`,
        );
      }
    }
  }
}

const en = ftl("en-US");
for (const code of Object.keys(glossary.zoteroLocales)) {
  const tr = ftl(code);
  for (const [key, { value }] of en) {
    const text = tr.get(key)?.value;
    if (text == null) continue;
    for (const t of zoteroTerms(glossary, code, value, text))
      if (!t.used) {
        problems++;
        console.log(`${code} ${key}: "${t.en}" should be "${t.official}"`);
      }
  }
}
console.log(problems ? `${problems} problem(s)` : "All Zotero terms match.");
process.exit(problems ? 1 : 0);
