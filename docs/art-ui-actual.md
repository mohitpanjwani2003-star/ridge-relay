# Ridge Relay - Actual assets + Home/HUD (Shizuka, Doraemon seq 11386)

Nobita build (commit c54ee479c988a8b16edcd6275631b879125afe98) se joda, uske files chhede bina.

## Assets (natural matte, plastic nahi)
- `art/glider/glider.svg` + `glider_material.tres` (warm cream wing, burnt-orange tips, roughness 0.82)
- `art/rings/ring.svg` + `ring_material.tres` (golden ring, orange segments, roughness 0.62)
- `art/rings/landing_pad.svg` + `landing_material.tres` (grass pad, cream rings, orange flags, roughness 0.95)
- `art/environment/ridge.svg` (sky, sun, layered ridges), `art/ui/icon_play|pause|restart.svg`

## Actual UI
- `scenes/ui/home.tscn` + `scripts/ui/home.gd`: ridge background, glider, title, Play (64px), How to play, Sound, best score. Play Nobita ki `scenes/main.tscn` load karke uspar HUD attach karta hai.
- `scenes/ui/hud.tscn` + `scripts/ui/hud.gd`: Score left, timer centre-right, Pause right (56px), message, score pop, drag hint bottom-left, Restart bottom-right (160x64). Beech ka rasta khaali, 16px margin, labels mouse/touch block nahi karte.
- HUD bound game se score/time/message padhta hai, prototype HUD layer chhupata hai, Restart game ke restart ko bulata hai, Pause tree pause/resume karta hai.

## Nobita ke liye ek-line jod
Entry scene home karna hai taaki game home se shuru ho:
`run/main_scene="res://scenes/ui/home.tscn"` (project.godot [application] me).
Uske baad Play -> main + HUD apne aap. Materials chaaho to glider/ring/pad nodes par upar wale .tres laga do.

## Proof
`docs/actual-ui-proof.html` - phone 390x844 + PC, home + HUD, wahi assets/layout jo Godot scenes me hai.
Godot binary is environment me nahi hai, isliye Godot runtime screenshot abhi nahi; HTML proof cloud browser me check kiya gaya (commit ke baad link).
Live publish Mohit approval bina nahi. Purana Draw & Guess nahi chhua.
