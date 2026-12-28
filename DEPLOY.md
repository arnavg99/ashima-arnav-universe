# Publish "Our Little Universe" (frontend + backend), start to finish

Total time: about 20 minutes. All free.

## PART 1: Backend (Supabase)
1. supabase.com > Sign up > **New project** (pick a strong database password, region near India e.g. Mumbai).
2. Left menu **SQL Editor** > New query. Paste and Run, one file at a time, in this order:
   `backend/01_schema.sql`, then `backend/02_storage.sql`, then `backend/04_open_when_defaults.sql`.
   Each should say "Success".
3. **Authentication > Sign In / Providers > Email**: turn OFF "Allow new users to sign up". Save.
4. **Authentication > Users > Add user > Create new user**: Arnav's email + password, tick "Auto Confirm User".
5. SQL Editor: open `backend/03_add_users.sql`, replace `ARNAV_EMAIL_HERE` with that email, run only the first block.
6. **Project Settings > API**: copy **Project URL** and **anon public** key.
7. Open `config.js`, paste them:
   ```js
   SUPABASE_URL: "https://xxxx.supabase.co",
   SUPABASE_KEY: "eyJ...anon key...",
   SPECIAL_DATE: "2026-06-22"
   ```
   NEVER paste the service_role key.

## PART 2: Frontend (Netlify, easiest)
Option A, drag and drop (no GitHub needed):
1. app.netlify.com > Sign up > **Add new site > Deploy manually**.
2. Drag the whole `our-little-universe` folder onto the page (after step 7 above).
3. Wait 10 seconds. You get a link like `https://random-name.netlify.app`.
4. Site settings > Change site name to something like `our-little-universe`.

Option B, from GitHub:
1. Upload the folder to a (private is fine) GitHub repo.
2. Netlify > **Add new site > Import from Git** > pick the repo > Deploy. Every future change on GitHub updates the site automatically.

Option C, GitHub Pages (needs a public repo on the free plan):
Repo > Settings > Pages > Source: Deploy from a branch > `main` / root.

## PART 3: Check that it works
1. Open your link > press **Enter Our Universe** > sign in with Arnav's email and password.
2. Photos > Upload photos > refresh the page > photos are still there.
3. Voice notes > Record voice > allow the microphone (works only on https links).
4. Supabase > Table Editor: you should see your rows. Storage > universe: you should see your files.
5. Open the link on your phone and sign in too.

## PART 4: Invite Ashima
1. Supabase > Authentication > Users > Add user: her email + password (Auto Confirm).
2. SQL Editor: run the Ashima block in `backend/03_add_users.sql` with her email.
3. Send her the link, email and password. She can change nothing in the database except through the site.

## If something goes wrong
| What you see | Fix |
|---|---|
| Site opens but says nothing is saved after refresh | `config.js` still has PASTE_... values, so it is using device-only mode. Paste the real URL and key and re-upload. |
| "Invalid login credentials" | Wrong email/password, or user not "Auto confirmed". |
| Signed in then sent back to the first screen | You did not run `03_add_users.sql`. |
| "new row violates row-level security policy" | Your user is not in the `profiles` table, or `01_schema.sql` did not finish. |
| Upload fails | File larger than 50 MB, or `02_storage.sql` was not run. |
| Mic does not record | Open the https link (not a file on your computer) and allow microphone permission. |
| Old version still shows after update | Hard refresh (Ctrl+Shift+R) or clear the site cache. |

## Keep it safe
- Keep sign-ups OFF. Use long passwords. Never share the service_role key.
- Supabase free projects pause after 7 days of no use: open the site once a week, or press Restore in the dashboard.
- Back up: Supabase > Database > Backups, and keep your original photos too.
