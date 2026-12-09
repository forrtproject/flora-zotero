# Setting up the FLoRA Zotero translation review relay

The translation review page, https://forrt.org/flora-zotero/translate/, lets
volunteers check the plugin's translations. To send a review they need a small
Cloudflare Worker (the "relay"). The relay turns each review into a pull
request on `forrtproject/flora-zotero`, opened by a GitHub App, so reviewers
don't need a GitHub account.

This guide sets that up. It takes about 20 minutes.

## What you need

- **Owner** rights on the `forrtproject` GitHub organisation.
- Access to the **FORRT Cloudflare account**. The free plan is enough.
- **Node.js 20 or newer** and **git** on your computer.

At the end you send back two values: the **Worker URL** and the **Turnstile
site key**. Neither is secret. Never send the `.pem` file or any key marked
"secret".

---

## Part A: Create the GitHub App

1. Open https://github.com/organizations/forrtproject/settings/apps/new.
2. Fill in the form:
   - **GitHub App name:** `flora-zotero-translation-review`. If that name is
     taken, add `-forrt`. The name doesn't matter to the relay.
   - **Description** (optional): `Opens pull requests from the FLoRA Zotero
     translation review page.`
   - **Homepage URL:** `https://forrt.org/flora-zotero/translate/`
   - **Identifying and authorizing users:** leave it empty and unticked.
   - **Post installation:** leave it empty.
   - **Webhook:** **untick "Active"**.
3. Under **Permissions → Repository permissions**, set:
   - **Contents:** Read and write
   - **Pull requests:** Read and write
   - **Metadata:** Read-only. GitHub sets this itself.
   - Leave everything else, including Organization and Account permissions,
     as **No access**.
4. **Where can this GitHub App be installed?** Choose **Only on this account**.
5. Click **Create GitHub App**.
6. You'll land on the app's **General** page. Write down the **App ID**. It's a
   number near the top. Don't use the Client ID, which starts with `Iv`.
7. Scroll to **Private keys** and click **Generate a private key**. A `.pem`
   file downloads. Keep it safe until Part D, then delete it.
8. In the left sidebar, click **Install App**, then **Install** next to
   `forrtproject`.
9. Choose **Only select repositories**, pick **flora-zotero**, and click
   **Install**.

## Part B: Create the Turnstile widget (spam protection)

1. Log in at https://dash.cloudflare.com with the FORRT account.
2. In the left menu, open **Turnstile** (it's under "Application security" in
   some layouts), then click **Add widget**.
3. Fill in the form:
   - **Widget name:** `flora-zotero translation review`
   - **Hostnames:** add `forrt.org`. It must be `forrt.org`, not
     `forrtproject.github.io`.
   - **Widget mode:** Managed
   - **Pre-clearance:** No
4. Click **Create**. Write down both values it shows:
   - the **Site key**, which is public and gets sent back at the end;
   - the **Secret key**, which is only used in Part D and never sent to anyone.

## Part C: Get the code

In a terminal:

```sh
git clone -b staging https://github.com/forrtproject/flora-zotero.git
cd flora-zotero/site/translation-review-worker
```

Open `wrangler.toml` in this folder and check that this line reads:

```toml
ALLOWED_ORIGINS = "https://forrt.org,https://staging.forrt.org"
```

The relay rejects reviews from any other address.

Deploy this folder's Worker, `flora-zotero-translation-review`. Another FORRT
relay, such as forrt-ore's `ore-translation-feedback`, can't open pull
requests on flora-zotero.

## Part D: Log in to Cloudflare and store the secrets

Run every command from `flora-zotero/site/translation-review-worker`. The first
`npx wrangler` command may ask to install wrangler; answer **y**.

1. Log in. A browser window opens; allow access with the FORRT account:

   ```sh
   npx wrangler login
   ```

   If you have more than one Cloudflare account, wrangler asks which to use.
   Pick the FORRT one.

2. Store the **App ID** from Part A step 6:

   ```sh
   npx wrangler secret put GITHUB_APP_ID
   ```

   Paste the number when asked. If wrangler says the Worker doesn't exist yet
   and offers to create it, answer **yes**.

3. Store the **private key** from Part A step 7. Use the real path to the
   `.pem` file.

   Windows (PowerShell):

   ```powershell
   Get-Content "$HOME\Downloads\<file-name>.pem" -Raw | npx wrangler secret put GITHUB_APP_PRIVATE_KEY
   ```

   macOS or Linux:

   ```sh
   npx wrangler secret put GITHUB_APP_PRIVATE_KEY < ~/Downloads/<file-name>.pem
   ```

4. Store the Turnstile **Secret key** from Part B step 4:

   ```sh
   npx wrangler secret put TURNSTILE_SECRET
   ```

5. **Delete the `.pem` file.** Anyone who has it can write to flora-zotero
   through the app. If it's lost, you can generate a new one on the app's page.

## Part E: Deploy

```sh
npx wrangler deploy
```

When it finishes it prints the Worker URL, which looks like
`https://flora-zotero-translation-review.<something>.workers.dev`.

**Quick check:** open that URL in a browser. You should get a short "not found"
style reply. That's normal: the relay only answers reviews sent by the page.
An error page from Cloudflare itself means the deploy didn't work.

## Part F: Send back two values

Send these to whoever shared this guide:

1. the **Worker URL** from Part E, and
2. the Turnstile **Site key** from Part B.

They'll add both to the review page. Once that change is merged, the page shows
a **Send review** button and validation can start.

---

## If something goes wrong later

The relay's logs show what failed. Run this from the same folder, then send a
test review from the page:

```sh
npx wrangler tail
```

| Message in the logs or page              | Fix                                                                              |
| ---------------------------------------- | -------------------------------------------------------------------------------- |
| `installation lookup 404`                | The app isn't installed on flora-zotero (Part A, steps 8–9).                     |
| `installation lookup 401`                | Wrong App ID or private key. Redo Part D steps 2–3, then `npx wrangler deploy`.  |
| Review rejected as coming from elsewhere | `ALLOWED_ORIGINS` in `wrangler.toml` isn't `https://forrt.org` (Part C).         |
| Spam check fails on the page             | The Turnstile hostname isn't `forrt.org`, or the secret is wrong (Part B, D4).   |
