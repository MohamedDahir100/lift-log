# Lift Log

A personal workout tracker that runs as a web app on an iPhone home screen and saves every set to Supabase.
It is a single `index.html` with plain JavaScript and no build step, hosted free on GitHub Pages.

## Files

| File | What it is |
| --- | --- |
| `index.html` | The whole app: program, progression rules, UI, sync |
| `schema.sql` | Tables and row-level security; run once in Supabase |
| `seed.sql` | This week's numbers (Nov 30 to Dec 2, 2026), so the first suggestions are real |
| `manifest.json`, `icons/` | Home-screen icon and full-screen launch |
| `sw.js` | Lets the app open with no signal; sets saved offline sync later |

## Setup

1. Create a free project at [supabase.com](https://supabase.com).
2. In **SQL Editor**, paste and run `schema.sql`.
3. In **Authentication → Sign In / Providers → Email**, turn off **Confirm email**.
4. In **Project Settings → API**, copy the **Project URL** and the **anon public** key into the `CONFIG` block at the top of `index.html`. Never use the `service_role` key.
5. Commit and push. GitHub Pages serves the site at `https://mohameddahir100.github.io/lift-log/`.
6. On the iPhone, open that link in Safari, tap **Create account**, then **Share → Add to Home Screen**.
7. Optional: put your email into `seed.sql` and run it in the SQL Editor to load this week's sessions.
8. In **Authentication → Sign In / Providers**, turn off **Allow new users to sign up** so nobody else can make an account.

## Notes

- The anon key is public by design. Row-level security limits every row to its owner, so keep RLS on.
- Supabase pauses free projects after about a week with no use. Restore from the dashboard; data is kept.
- To change the program, edit the `PROGRAM` object near the top of the script in `index.html`.
