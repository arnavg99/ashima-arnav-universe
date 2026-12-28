# Our Little Universe: backend setup (Supabase)

1. Go to supabase.com, make a free account, then New project.
2. Open SQL Editor and run these files one by one, in order:
   - 01_schema.sql
   - 02_storage.sql
   - 04_open_when_defaults.sql (optional)
3. Authentication > Sign In / Providers > turn OFF "Allow new users to sign up".
4. Authentication > Users > Add user: Arnav's email and password (tick Auto confirm).
5. In 03_add_users.sql replace ARNAV_EMAIL_HERE with that email and run it.
6. Project Settings > API: copy the Project URL and the anon public key into config.js.
   NEVER use the service_role key in config.js.
7. Upload index.html and config.js together to Netlify or Vercel (or any host with HTTPS).
8. Open the site, press Enter Our Universe, and sign in.

## Inviting Ashima
Create her user in Authentication > Users, then run the Ashima block in 03_add_users.sql.
She signs in with her own email and password. Her drafts stay private from Arnav and vice versa.

## Security notes
- Every table and the "universe" bucket are locked by Row Level Security.
  Only people listed in the profiles table can read or write anything.
- The anon key is public by design; RLS is what keeps your data safe.
- Use strong passwords, and keep sign-ups switched off.
