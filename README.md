# LoveTown 3.0 — 3D multiplayer web game starter

A playable Three.js town with Supabase Auth, persistent player profiles, realtime presence/position broadcasts and town chat. Responsive HUD includes mobile joystick and landscape layout.

## 1) Requirements
- Node.js 20+ (18.18+ may work)
- A Supabase project
- GitHub account (for deployment)

## 2) Configure Supabase
1. Create a project at https://supabase.com/dashboard.
2. Open **SQL Editor → New query** and run all of `supabase/schema.sql`.
3. Open **Project Settings → API**. Copy Project URL and the publishable/anon key. Never use the `service_role` key in a browser app.
4. In this project, copy `.env.example` to `.env` and fill:
   ```
   VITE_SUPABASE_URL=https://YOUR-PROJECT.supabase.co
   VITE_SUPABASE_ANON_KEY=YOUR_PUBLIC_ANON_OR_PUBLISHABLE_KEY
   ```
5. In Supabase **Authentication → URL Configuration**, set your local Site URL to `http://localhost:5173`. Add your deployed URL to Redirect URLs.

## 3) Run locally
```bash
npm install
npm run dev
```
Open the URL printed by Vite, usually `http://localhost:5173`. Register two test accounts in two browser sessions to test online presence/chat.

## 4) Deploy to a public URL (Vercel)
1. Push this folder to a GitHub repository.
2. Go to https://vercel.com/new and import the repository.
3. Framework preset: **Vite**. Build command: `npm run build`. Output directory: `dist`.
4. Add environment variables `VITE_SUPABASE_URL` and `VITE_SUPABASE_ANON_KEY` in Vercel Project Settings → Environment Variables.
5. Deploy. Vercel provides a public `https://...vercel.app` URL.
6. Add that URL in Supabase Authentication → URL Configuration → Redirect URLs. Redeploy if you change environment variables.

Alternative: Netlify can deploy with build command `npm run build` and publish directory `dist`.

## LoveTown 3.0 updates
- Updated project and interface version to 3.0.
- Uses Vietnam/local device date for daily reset rather than UTC date.
- Event reward is recorded per profile and cannot be claimed repeatedly through the normal UI.
- Removes remote avatar meshes when their users leave the realtime presence room.
- Prevents duplicate game startup during auth session restoration and auth callbacks.
- Adds mobile safe-area spacing, smaller-screen layout adjustments, and accessible viewport zoom.
- Adds an SQL migration for existing Supabase projects (`event_claimed`).

## Features included
- Pastel 3D town made with Three.js primitives: roads, houses, trees, signs, lighting, fog and shadows.
- Keyboard WASD/arrows and mobile touch joystick.
- Camera follows the local avatar.
- Supabase email/password sign-up and sign-in.
- Persistent profile: coins, level, XP, hearts, job, inventory, business and quest progress.
- Supabase Realtime Presence for online residents; Broadcast for positions and chat.
- New-player and daily quest panels; jobs, shop, business, event reward, residents list.
- Responsive HUD; landscape mobile gets compact side HUD.

## Important production limitations / next engineering steps
This is a complete runnable **starter/MVP source project**, not a finished commercial-scale Play Together clone.
- Realtime avatar positions use Supabase Broadcast. This demo receives remote positions but does not yet interpolate movement or clean up remote avatars when a user leaves. Presence list reflects live users.
- The world is currently a stylized low-poly 3D prototype made from primitives, not custom 3D character/building assets.
- Chat and profile data are real Supabase-backed/realtime when configured. The client-side economy is prototype-grade: a modified browser can tamper with rewards. Before public launch, implement server-validated RPC/Edge Functions for quests, purchases, business income and event claims, plus rate limits and moderation.
- Add a dedicated `messages` table if chat history must persist; current chat is live broadcast only.
- Add friend requests, marriage/relationship systems, avatar cosmetics, inventory equip, admin event controls, analytics, backups and abuse reporting as separate server-backed modules.
- Configure Supabase Auth email verification and password policies. Never commit `.env`.

## Controls
- PC: W/A/S/D or arrow keys.
- Mobile: touch and drag the left joystick.
- Click HUD actions to open jobs, shop, business, event and residents.

## Deploy using only a phone
See [`HUONG_DAN_UPLOAD_DIEN_THOAI.md`](./HUONG_DAN_UPLOAD_DIEN_THOAI.md) for the step-by-step GitHub + Supabase + Vercel process from Safari/Chrome on iPhone or Android.
