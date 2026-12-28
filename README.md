# Our Little Universe

A private romantic memory website for two: photos, videos, voice notes, letters, timeline, music, games and a night sky of memories.

## Files
- `index.html`: the whole website (frontend)
- `config.js`: Supabase URL, anon key and your special date
- `backend/`: SQL files and setup guide for Supabase (database, security, storage)

## Put it online with GitHub Pages
1. Repo > Settings > Pages > Source: "Deploy from a branch" > Branch: `main` / root > Save.
2. After a minute your site is live at `https://YOUR-USERNAME.github.io/REPO-NAME/`.

## Connect the backend
Follow `backend/README.md`, then paste your Project URL and anon key into `config.js`.
Without Supabase the site still works and saves on that device only.

## Security
- Never put the `service_role` key anywhere in this repo.
- Keep the repo **Private** if you can (GitHub Pages for private repos needs a paid plan; otherwise use Netlify or Vercel).
- Your data is protected by Row Level Security in Supabase, not by hiding the anon key.
