# Localization Guide for Zotero Replication Checker

This plugin supports multiple languages through Fluent localization files. The plugin automatically detects the user's Zotero language preference and uses the appropriate translation.

## How Localization Works

1. **Automatic Detection**: The plugin detects the user's Zotero language setting (e.g., `de`, `fr`, `es`, `en-US`)
2. **Locale Loading**: It loads the corresponding `.ftl` file from `addon/locale/{language}/replication-checker.ftl`
3. **Fallback**: If a translation doesn't exist for the user's language, it falls back to English (`en-US`)
4. **Hardcoded Fallback**: If locale files can't be loaded, it uses hardcoded English strings

## Supported Languages

Currently supported languages:

- **English (en-US)**: `addon/locale/en-US/replication-checker.ftl` ✅
- **German (de)**: `addon/locale/de/replication-checker.ftl` ✅
- **French (fr)**: `addon/locale/fr/replication-checker.ftl` ✅
- **Spanish (es)**: `addon/locale/es/replication-checker.ftl` ✅
- **Portuguese - Brazil (pt-BR)**: `addon/locale/pt-BR/replication-checker.ftl` ✅
- **Portuguese - Portugal (pt-PT)**: `addon/locale/pt-PT/replication-checker.ftl` ✅
- **Arabic (ar)**: `addon/locale/ar/replication-checker.ftl` ✅
- **Chinese Simplified (zh-CN)**: `addon/locale/zh-CN/replication-checker.ftl` ✅
- **Korean (ko)**: `addon/locale/ko/replication-checker.ftl` ✅

## Adding a New Language

To add support for a new language, follow these steps:

### Step 1: Create a New Locale Directory

Create a new directory under `addon/locale/` with the language code:

```
addon/locale/{language-code}/
```

**Common language codes:**

- French: `fr` (Zotero may report `fr-FR` — the plugin tries both)
- Spanish: `es` (Zotero may report `es-ES` — the plugin tries both)
- Portuguese (Brazil): `pt-BR`
- Italian: `it`
- Chinese (Simplified): `zh-CN`
- Japanese: `ja`
- Russian: `ru`
- Korean: `ko` (Zotero may report `ko-KR` — the plugin tries both)
- Arabic: `ar`

> **Note:** The plugin automatically tries both the full locale code (e.g. `fr-FR`) and the base language code (e.g. `fr`) before falling back to English. So you can name your folder with either format.

### Step 2: Copy the English Template

Copy the English `.ftl` file as a starting point:

```bash
cp addon/locale/en-US/replication-checker.ftl addon/locale/{language-code}/replication-checker.ftl
```

### Step 3: Translate All Strings

Open `addon/locale/{language-code}/replication-checker.ftl` and translate all strings.

**Important guidelines:**

1. **Keep the key names unchanged** (e.g., `replication-checker-tools-menu`)
2. **Translate only the text after the `=` sign**
3. **Preserve placeholders** like `{ $itemCount }`, `{ $title }`, etc.
4. **Keep HTML tags** intact (e.g., `<a href="{ $url }">`)
5. **Maintain line breaks** (`\n`) in the same positions
6. **Use Zotero's own words** for Zotero's interface terms (library, collection, item, tag, note, Settings, Tools, …), exactly as Zotero's official translation has them. They are listed in `docs/translate/zotero-terms.json`; `node scripts/zotero-terms.mjs` (also run by `npm test`) flags a message that uses a different word. For a new language, add its Zotero locale folder to `zoteroLocales` and its terms, then run `node scripts/zotero-terms.mjs --zotero <path to a zotero/zotero checkout>` to confirm them.

### Step 4: Test the Translation

1. Build the plugin:

   ```bash
   npm run build
   ```

2. Install the built XPI in Zotero

3. Change Zotero's language:
   - Go to **Edit → Preferences → Advanced → General**
   - Set your language preference
   - Restart Zotero

4. Verify that all text appears in the new language

## Translation Example

**English (en-US):**

```ftl
replication-checker-tools-menu = Check Current Library for Replications
replication-checker-readonly-dialog-message =
    This library is read-only. We found { $itemCount } item(s) with { $replicationCount } replication(s).

    Would you like to copy the original articles and their replications to your Personal library's "Replication folder"?
```

**German (de):**

```ftl
replication-checker-tools-menu = Aktuelle Bibliothek auf Replikationen prüfen
replication-checker-readonly-dialog-message =
    Diese Bibliothek ist schreibgeschützt. Wir haben { $itemCount } Eintrag/Einträge mit { $replicationCount } Replikation(en) gefunden.

    Möchten Sie die Originalartikel und ihre Replikationen in den "Replikationsordner" Ihrer persönlichen Bibliothek kopieren?
```

## Special Considerations

### Tags and Notes

Tags and notes are also localized! When a user has Zotero set to German, they will see:

**Tags:**

- "Has Been Replicated" → "Wurde repliziert"
- "Is Replication" → "Ist Replikation"
- "Original present in Read-Only Library" → "Original in schreibgeschützter Bibliothek vorhanden"

**Note Content:**
The replication note's heading "Replications Found" → "Replikationen gefunden"

This means researchers can share their libraries with colleagues using different languages, and each person will see tags and notes in their preferred language.

### Plural Forms

Counts use Fluent select blocks. English only needs `[one]` and `*[other]`, but
a translation may add every plural category its language has (`[zero]`,
`[two]`, `[few]`, `[many]`; see the
[CLDR plural rules](https://www.unicode.org/cldr/charts/latest/supplemental/language_plural_rules.html)).
The plugin picks the variant with `Intl.PluralRules` for the loaded locale, and
an exact number such as `[0]` wins over a category. A message may contain
several select blocks one after another (Arabic uses this for "added N new and
updated M existing"), but not one inside another. Keep `*[other]` as the last,
default variant.

```fluent
onboarding-features-languages-title =
    { $languageCount ->
        [two] لغتان
        [few] { $languageCount } لغات
       *[other] { $languageCount } لغة
    }
```

### Right-to-Left Languages

Inserted values (`{ $title }`, `{ $folderName }`, numbers) are wrapped in
Unicode isolation marks, as Fluent itself does, so an English title inside
Arabic text keeps its own direction and punctuation. Don't add direction marks
to the locale file yourself.

### Performance

Localization has minimal overhead:

- Locale files are loaded once on startup
- String lookups are cached by Zotero
- Fallback to English is instant if a translation is missing

## Testing Your Translation

### Checklist

- [ ] All menu items appear correctly
- [ ] Dialog messages are properly formatted
- [ ] Progress messages display correctly
- [ ] Tags appear in the new language
- [ ] Notes are created with translated headings
- [ ] Placeholder values (like `{ $count }`) are properly substituted
- [ ] Multi-line messages maintain proper formatting
- [ ] No missing strings (check debug output for warnings)

### Debug Output

Enable Zotero debug output to verify locale loading:

1. **Help → Debug Output Logging** → Enable
2. Look for:
   ```
   [ReplicationChecker] Locale loaded: de
   ```
   or
   ```
   [ReplicationChecker] Fallback to en-US locale
   ```

## File Structure

```
addon/locale/
├── en-US/
│   └── replication-checker.ftl    # English (default)
├── de/
│   └── replication-checker.ftl    # German
├── fr/                             # Add more languages here
│   └── replication-checker.ftl
└── es/
    └── replication-checker.ftl
```

## Reviewing an Existing Translation

Use the review page: https://forrtproject.github.io/flora-zotero/translate/.
It shows English and your language side by side, matched by key, and flags
missing placeholders and button text that is too long. It lists every message,
with **Looks good** already ticked on the ones verified before; tick **Only
show what needs review** to see just those that are new or changed since. Edit what
reads wrong, tick **Looks good** on what is right, and send: the page opens a
pull request for you, with no GitHub account needed. Messages already in
someone's open review pull request are marked **In open review** and skipped by
**Only show what needs review**, so nobody checks them twice. How it works is in
`site/translation-review-worker/README.md`.

## Contributing Translations

We welcome translations! To contribute:

1. Fork the repository
2. Add your translation following the steps above
3. Test thoroughly with Zotero set to your language
4. Submit a pull request with:
   - Your new `.ftl` file
   - A note about which Zotero language code it corresponds to
   - Confirmation that you've tested all features

## Need Help?

- **Fluent Syntax Guide**: https://projectfluent.org/fluent/guide/
- **Zotero Localization**: https://www.zotero.org/support/dev/client_coding/localization
- **File an issue**: For help with translations or to report missing strings

## Complete String List

See `addon/locale/en-US/replication-checker.ftl` for the complete list of all translatable strings. The file includes:

- **Menu items** (2 strings)
- **Progress messages** (10 strings)
- **Alerts and errors** (7 strings)
- **Dialog messages** (8 strings)
- **Read-only library handling** (2 strings)
- **Result messages** (6 strings)
- **Tags** (7 strings)
- **Note template** (4 strings)
- **Replication item details** (7 strings)
- **First run prompt** (2 strings)

**Total: ~55 strings to translate**
