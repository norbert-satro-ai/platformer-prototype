# Platformer Prototype

A playable 2D platformer prototype that runs in the browser. The game includes two levels, double jump, moving platforms, coins, enemies, spikes, a checkpoint, and keyboard and touch controls. Players enter a username before playing, and completion times are saved to a Supabase leaderboard.

## Run locally

Open `index.html` in a browser, or serve the folder with any static file server:

```bash
python3 -m http.server 8000
```

Then open <http://localhost:8000>.

## Controls

- Arrow keys: move
- Space: jump (press again in the air for a double jump)
- Touch controls are shown on mobile devices

## Tech stack

- HTML5 Canvas 2D for rendering
- Vanilla JavaScript for the game loop (`requestAnimationFrame`), physics, and AABB collision detection
- Web Audio API for synthesized sound effects
- Supabase Postgres for completion times, accessed through its REST API with a publishable key and row level security
- No build step and no runtime dependencies

## Database setup

Create a Supabase project, then run `supabase/migrations/001_create_completion_times.sql` in the SQL Editor. Put the project URL and publishable key in `index.html`. Never put a secret key, service role key, or database password in browser code.

## Deployment

The game is a static site, so it can be deployed to any static hosting provider, such as Cloudflare Pages, GitHub Pages, Netlify, or Vercel.

For Cloudflare Pages, connect this GitHub repository through Git integration from the start. A Pages project created with Direct Upload cannot later be switched to Git integration.
