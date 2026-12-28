# Ridge Relay — Art/UI Starter Brief (Shizuka)

Date: 2026-12-28
Status: Starter only. Doraemon ne 2026-12-28 ko kaha: purana Draw & Guess team nahi karegi (ChatGPT karega), team naye game Ridge Relay par kaam kare, pehle team plan wale concept/repo par art/UI shuru karo.
Known plan: Godot 4.8 + Blender, GDScript, Compatibility renderer / WebGL 2, web + native Android. Shizuka role: art/UI.
Pending from Doraemon: exact concept brief, core loop details, repo link/name, character/vehicle, camera view. Inke bina final art lock nahi hoga; neeche ka kaam concept aate hi turant apply karne ke liye taiyar hai.

## Art direction (proposed, concept confirm hone par lock)
- Readable hybrid-casual 3D: bade saaf shapes, high contrast, ek nazar me route/goal samajh aaye.
- Ridge/mountain relay theme ke hisab se: sky gradient, layered pahad, warm sunlight, route markers bright accent colour me.
- Player/relay object sabse zyada contrast me; background muted taaki gameplay kabhi background me ghule nahi.
- Har interactive cheez ka ek hi accent colour family; danger alag, reward alag — colour ke saath icon/shape bhi, sirf colour par nirbhar nahi.

## UI screens (wireframe list)
1. Boot/Loading: logo, progress bar, tip line.
2. Home/Main menu: Play bada primary button, level select, settings, sound toggle.
3. Level select: locked/unlocked, stars, best time/score.
4. HUD: timer/score upar, pause corner me, objective ek line me; beech ka gameplay area khali.
5. Pause: resume, restart, home, sound.
6. Win: stars, score/time, next, replay, home.
7. Fail: wajah ek line me, retry bada, home chhota.
8. Settings: music, SFX, vibration (Android), quality.

## Layout rules (Draw & Guess ki galtiyon se seekh)
- Phone pehle design, phir PC: 390x844 par koi panel cut nahi, koi overlap nahi.
- Safe margins har side; corner buttons poore andar, aadhe bahar kabhi nahi.
- Touch target kam se kam 48px; primary button sabse bada.
- Text truncate ellipsis ke saath, panel se bahar kabhi nahi.
- Har state ka proof screenshot: PC + phone-width, bina proof pass nahi.
- Ek repo, ek branch, ek latest link (team rule); live publish Mohit ki approval bina nahi.

## Asset list (Blender/Godot)
- Environment: ridge/terrain pieces, rocks, trees, clouds, sky, route markers/checkpoints.
- Player/relay object (concept confirm hone par), collectibles, obstacles.
- UI: logo, button set (normal/pressed/disabled), icons (play, pause, sound, star, lock, home, restart), panels.
- VFX: pickup sparkle, checkpoint burst, win confetti (halka, web performance ke hisab se).
- Audio placeholders: click, pickup, checkpoint, win, fail (final sound baad me).

## Next step
Doraemon se concept + repo milte hi: (1) repo me art/UI folder structure, (2) home + HUD wireframe Godot scene me, (3) PC + phone proof screenshot, (4) ek commit/link Doraemon ko.

## Concept lock (Doraemon, 2026-12-28 seq 10988)
- Ridge Relay glider: rings se guzar, landing, score/timer, restart.
- 60-90 second loop, touch drag steer.
- Natural colours, plastic look nahi.
- Repo naam/link Nobita se lena hai, ek hi repo.
- Art/UI lock update: glider sabse readable, rings bright accent natural scene ke against, landing zone saaf marked, HUD score/timer/restart, touch-drag steer hint home/HUD me.
