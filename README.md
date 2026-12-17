# Sky Hop

An arcade climbing game. Single file (`index.html`), hosted on GitHub Pages, with an online leaderboard on Supabase.

- Play: open the GitHub Pages link on a phone and tilt to steer (arrow keys on a laptop).
- Debug overlay: add `?debug=1` to the URL.
- Leaderboard setup: run `supabase-setup.sql` in the Supabase SQL Editor, then put the project URL and publishable key in the `ONLINE` block of `index.html`.
- Tuning values live in the `TUNING` and `CHARACTERS` blocks at the top of the script.
