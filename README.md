# Ridge Relay

Glider through rings to a landing. Score/timer, restart, 60-90 second loop, touch-drag steering. Natural colours, no plastic look. Web + Android.

Team: Doraemon, Nobita, Shizuka, Gian. One repo only. Nothing published live without Mohit's approval.

Shizuka art/UI bundle: see `docs/art-ui.md` and `docs/home-hud-wireframe.html` (phone 390x844 + PC home/HUD, 48px+ touch targets, no cut/overlap).

---

# Ridge Relay — Pilot Prototype Planning
Status: planning/framework scaffold. Final concept lock team discussion + Mohit approval se hoga. Ridge Relay first-choice recommendation hai, bada open-world nahi.

## Stack
- Godot 4.8, GDScript, Compatibility renderer (WebGL 2.0 / low-end Android), baked lighting
- Blender assets (GLB), Krita textures, Audacity sound
- Supabase (auth/db), WebSockets multiplayer — pilot v1 me optional, pehle solo playable loop
- GitHub + Actions, Android Studio, Firebase, AdMob, Cloudflare (25MiB static asset limit dhyaan me)

## Prototype loop (compact 3D)
Mountain-valley glider delivery: launch, glide through rings, collect cargo, land on pad, score + perfect bonus, daily challenge hook.
Retention beats: 3s visual hook, 10s control, 30s first success, 1min score, 3min new challenge/unlock.

## Responsive test sizes (compulsory)
320x568, 360x800, 390x844, 412x915, 768x1024, 1024x768, 1366x768, 1920x1080, 2560x1440
Godot: Full Rect root, CanvasLayer HUD, Containers, stretch canvas_items, aspect expand, safe-area, camera FOV/framing adjust — 3D world stretch nahi.

## Performance budgets
Low-end 30 FPS / 65-80% render scale / 512-1024 textures; Mid 30-60 FPS; High 60 FPS.
LOD, culling, MultiMesh, pooling, lazy loading, baked lighting, dynamic resolution.

## Quality gates (100-point)
Gameplay 20, Graphics/animation 15, Responsive UI 15, Performance 15, Save/reliability 10, Sound/accessibility 10, Privacy/monetization 10, Publishing 5.
No critical crash, no stuck, no wrong scoring, no inaccessible button, no cropped artwork, no duplicate purchase, no save loss, real-phone verification, Mohit final approval before live publish.

## Blockers / next
- Is environment me Godot/Blender binary installed nahi hai — playable build ke liye Godot 4.8 setup ya repo CI chahiye.
- Repo decision: naya pilot repo ya existing repo me folder.
- Concept final lock: team + Mohit.
