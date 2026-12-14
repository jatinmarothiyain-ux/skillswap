# SkillSwap

Peer skill exchange and time-credit project for a college CT exam. The landing page displays roll number **2601040096**.

## Features

- Marketplace seeded with 12 fictional offers, search, category/level filters, cost/rating sorting and fully-booked handling.
- Four switchable demo members with 10 starting credits each.
- Booking checks for own offer, balance, taken or past slot, three-booking cap and overlapping sessions.
- One learner per time slot, unique confirmation IDs, cancellation with the 2-hour full/half refund rule (half rounded down), and slot release.
- Mentor completion after session start, learner earning only on completion, and one rating per completed session.
- Ledger for every balance change. Balances equal the starting 10 plus ledger entries.
- Browser storage by default; optional shared Supabase persistence.
- Responsive black, warm white, grey and brown interface; reset control is in Credit Wallet.

## Run locally

Open `index.html` in a browser, or run a static server in this folder, such as `python3 -m http.server 8000`, and visit `http://localhost:8000`.

## Supabase setup (optional)

1. Create a Supabase project and open its SQL Editor.
2. Run [`supabase/schema.sql`](supabase/schema.sql).
3. In `app.js`, set `SUPABASE_URL` and `SUPABASE_ANON_KEY` to the project URL and public anon/publishable key. Never put a service-role key in frontend code.
4. Publish the site and check the top-right status for “Synced to Supabase.”

This no-login assignment demo stores fictional data. The public database policy lets visitors read and change shared demo state. Do not use this setup for private or production data. A real multi-user service needs Supabase Auth and per-user row-level security.

## Deploy on Netlify

1. Push this folder to a GitHub repository using the SSH steps below.
2. In Netlify, select **Add new site → Import an existing project**, connect GitHub, and choose the repository.
3. Leave the build command empty and set the publish directory to `.`. `netlify.toml` already sets this.
4. Deploy, then open the `netlify.app` link in a private/incognito window to verify it loads without sign-in.

Manual deploy also works by uploading the project folder to Netlify; Git integration makes updates easier.

## Push to GitHub over SSH

If an SSH key already exists, inspect `~/.ssh` and add its `.pub` public key in GitHub **Settings → SSH and GPG keys → New SSH key**. Never share or upload the private key. If you need a key:

```sh
ssh-keygen -t ed25519 -C "your-github-email@example.com"
eval "$(ssh-agent -s)"
ssh-add ~/.ssh/id_ed25519
pbcopy < ~/.ssh/id_ed25519.pub
```

Add the copied public key to GitHub, then verify with `ssh -T git@github.com`. Create an empty GitHub repository, then from this folder:

```sh
git add .
git commit -m "Build SkillSwap peer learning app"
git branch -M main
git remote add origin git@github.com:YOUR_USERNAME/YOUR_REPOSITORY.git
git push -u origin main
```

If there is already an `origin`, inspect it with `git remote -v` and set its SSH URL before pushing. Do not paste private keys or tokens into chat.

## Short submission note

**Completed:** all five modules, booking/refund/credit rules, persistent state, demo reset, responsive UI and Netlify-ready configuration. **AI tool:** OpenAI Codex. **Known limitation:** members share one fictional demo state; public Supabase mode has open demo access. **Live URL:** add after Netlify deploy.
