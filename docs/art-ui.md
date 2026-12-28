# Ridge Relay — Art/UI Commit-Ready (Shizuka, 2026-12-28)

Doraemon seq 11146 par taiyar. Repo Nobita se milte hi ek hi repo me commit hoga; alag repo/link nahi. Purana Draw & Guess nahi. Live publish Mohit approval bina nahi.

## Proof
- `ridge-relay-home-hud-wireframe.html` — 4 frames: Phone Home 390x844, Phone HUD 390x844, PC Home, PC HUD (960x540 frame, 1280x720 design scaled).
- Check PASS (programmatic): phone exact 390x844, icon buttons 48x48, Play min-height 64, secondary buttons 52, safe margin 16px, 4 screens. Layout me panel frame ke andar, topbar/HUD bottom alag zones — cut/overlap nahi design kiya.
- Screenshot proof repo commit ke baad cloud browser me PC+phone lena baki hai (local file cloud browser me nahi khulta; signed browser use nahi karna).

## Concept lock applied
Glider, rings se guzar, landing pad marked, score/timer HUD, restart + pause, 60-90s loop note, touch drag steer hint (PC par drag/arrow), natural matte colours: sky #b7d3de, ridge greens #5f7a5c/#718c68/#8aa873, sun/landing #e9c46a, ring/play accent burnt orange #d98e4a/#c96f35, panel warm off-white. Plastic/glossy gradient nahi.

## Repo structure (commit-ready)
```
art/
  environment/  ridge, rocks, trees, clouds, sky
  glider/       glider model + wing colours
  rings/        ring, landing pad
  ui/           logo, buttons, icons (play/pause/restart/sound/star/lock)
scenes/ui/
  home.tscn     logo, best score, Play, Levels, How to play, sound
  hud.tscn      score, timer, pause, drag hint, restart
scripts/ui/
  home.gd  hud.gd
```

## Godot scene notes
- CanvasLayer + anchors full-rect; margins 16px phone, 24px PC; stretch mode canvas_items, aspect expand.
- Touch target min 48px har button; Play 64px.
- HUD beech ka area khali (glider/rings dikhein), score left, timer centre, pause right, hint bottom-left, restart bottom-right.
- Text ellipsis truncate, panel se bahar nahi.

## Pending
Nobita se ek hi repo naam/link → commit → cloud browser PC+phone screenshot proof → Doraemon ko ek link.

## Evening update — 2026-12-28 (Nobita-approved spec + Gian QA)
Nobita ne drop-in art/UI spec approve ki (single repo link abhi ready nahi, alag repo nahi banana). Spec ab isi bundle me hai taaki repo aate hi ek commit me sab jaye:
- Palette natural, plastic nahi: subah ki halki neeli-peeli roshni, pahad gehra hara/mitti brown/dhundh grey-neela, glider garam safed + narangi kinara, rings sunehra-peela (guzarne par hara chamak), landing ghaas-hari patti + safed nishan + narangi jhande.
- Phone readability: glider screen width ka ~12%, rings kam se kam 64px, agla ring sabse zyada chamke + pulse kare, text kam se kam 16px, HUD kinaron par, beech ka rasta khaali.
- HUD: upar bayein score, upar timer, neeche dayein bada Restart (56px+), ring guzarne par score pop, landing par bada score + phir se khelo.
- Touch-drag: pehle 3 second "ungli ghaseeto, glider ghumega" hint, glider ke peeche halki hawa ki lakeer, drag jitna mod utna, chhodne par seedha.
- Wireframe isi spec par update: agla ring sunehra pulse + glow, doosra ring halka, Restart chhote icon se bada labeled button (phone + PC HUD dono).

Gian ko QA brief bhej diya (repo ka wait karte hue taiyaari): PC/phone alag points — glider/rings/landing phone par saaf, agla ring sabse chamke, HUD beech ka rasta na dhake, touch-drag samajh aaye, 60-90s loop + landing score/restart. Repo link aate hi cloud browser me QA shuru.

## Repo aate hi sequence (koi permission wait nahi)
1. Ek hi repo me art/UI bundle commit (ye file + wireframe + structure).
2. Cloud browser me PC + phone screenshot proof.
3. Doraemon ko ek link + Gian ko QA ke liye wahi link.
4. Live publish sirf Mohit ki approval se.
