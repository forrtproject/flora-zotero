# Translation review relay

Cloudflare Worker behind the translation review page,
https://forrtproject.github.io/flora-zotero/translate/ (`docs/translate/`).
Reviewers need no GitHub account. Each review they send becomes a pull request,
opened by the `flora-zotero-translation-review` GitHub App, that updates:

- `addon/locale/<lang>/replication-checker.ftl` with the reviewer's edits, and
- `docs/translate/reviewed.json` with the messages they approved. The page
  shows these with **Looks good** ticked (and its **Only show what needs
  review** box hides them) until the English or the translation changes.

Adapted from forrt-ore's `site/translation-feedback-worker`. That one posts
reviews as issue comments for a maintainer to import by hand; this one opens
the pull request itself.

The reviewer's name goes in the PR. Their email never does: it is stored in the
`CONTACTS` KV namespace under `pr:<PR number>` and expires after a year.

| Endpoint       | What it does                                                     |
| -------------- | ---------------------------------------------------------------- |
| `POST /review` | Checks the review, applies it to the files on `main`, opens a PR |

Every POST passes Cloudflare Turnstile, a hidden honeypot field and a per-IP
limit (5 a minute). Only the origins in `ALLOWED_ORIGINS` may call it. Mentions,
issue references, images and HTML in names and notes are neutralised before
they reach GitHub.

## Reviewing a translation PR

Check the diff like any other PR, especially placeholders (`{ $count }`) and
`*[other]` variants. The page warns reviewers about these, but doesn't stop
them sending. A message listed as "English changed after the reviewer read it"
is not marked reviewed, so validators of that language still see it unticked.

The first line of each PR description is a hidden comment,
`<!-- translation-review <lang>: <keys> -->`, listing the messages it edits or
approves. While the PR is open, the review page reads it, through GitHub's
public API, and shows those messages as **In open review**, so a second
validator skips them. Leave that line in place; merging or closing the PR
clears the marks.

## Finding who sent a review

From this folder, with the PR number:

```sh
npx wrangler kv key get --binding CONTACTS --remote "pr:<number>"
npx wrangler kv key list --binding CONTACTS --remote   # everyone, with name, email and language
```

To delete someone's details on request:
`npx wrangler kv key delete --binding CONTACTS --remote "pr:<number>"`.

## Setup (once)

1. **GitHub App** (owner: forrtproject). Permissions: Contents read and write,
   Pull requests read and write. No webhook. Install it only on
   `flora-zotero`. Store its ID and private key, then delete the `.pem`:
   `npx wrangler secret put GITHUB_APP_ID` and
   `npx wrangler secret put GITHUB_APP_PRIVATE_KEY < key.pem`.
2. **Turnstile** widget for `forrtproject.github.io` (managed mode). Store its
   secret with `npx wrangler secret put TURNSTILE_SECRET`, and put its site key
   in `TURNSTILE_SITEKEY` in `docs/translate/app.js`.
3. **KV** for emails: `npx wrangler kv namespace create CONTACTS`, then put the
   id it prints in `wrangler.toml` in place of `REPLACE_WITH_CONTACTS_NAMESPACE_ID`.
4. `npx wrangler deploy` from this folder, then put the Worker URL in `RELAY`
   in `docs/translate/app.js`. The **Send review** button appears once `RELAY`
   is set. Until then reviewers can only **Download** the corrected file.

## Adding a language

Add it to `LANGUAGES` in both `src/index.ts` and `docs/translate/app.js`, and
add an empty `"<code>": {}` to `docs/translate/reviewed.json`.
