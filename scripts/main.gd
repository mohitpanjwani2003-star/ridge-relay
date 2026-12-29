extends Node3D

var glider: Node3D
var score := 0
var time_left := 90.0
var rings: Array = []
var delivered := false
var score_label: Label
var timer_label: Label
var message_label: Label
var smoke := false
var elapsed := 0.0
var touch_steer := 0.0
var touch_lift := 0.0
var message_timer := 0.0
const DEFAULT_MESSAGE := "Glide through the rings, land on the pad."

func _ready() -> void:
	glider = $Glider
	smoke = OS.get_cmdline_user_args().has("smoke")
	if smoke:
		Engine.time_scale = 8.0
	_build_rings()
	_build_hud()
	_apply_natural_materials()
	_build_scenery()
	var hud: Node = load("res://scenes/ui/hud.tscn").instantiate()
	add_child(hud)
	hud.call("bind_game", self)
	print("Ridge Relay pilot ready")

func _build_rings() -> void:
	for i in range(12):
		var ring := CSGTorus3D.new()
		ring.inner_radius = 2.4
		ring.outer_radius = 3.0
		ring.rotation_degrees = Vector3(90, 0, 0)
		ring.position = Vector3(sin(i * 1.2) * 6.0, 3.5 + (i % 2) * 1.5, -40.0 - i * 55.0)
		add_child(ring)
		rings.append({"node": ring, "passed": false, "missed": false})
	var pad := CSGCylinder3D.new()
	pad.radius = 6.0
	pad.height = 0.4
	pad.position = Vector3(0, 0.2, -720)
	pad.name = "DeliveryPad"
	add_child(pad)

func _build_hud() -> void:
	var layer := CanvasLayer.new()
	add_child(layer)
	var root := VBoxContainer.new()
	root.set_anchors_preset(Control.PRESET_TOP_WIDE)
	root.add_theme_constant_override("separation", 4)
	layer.add_child(root)
	score_label = _label(root, "Score: 0")
	timer_label = _label(root, "Time: 60")
	message_label = _label(root, DEFAULT_MESSAGE)
	var touch_row := HBoxContainer.new()
	touch_row.set_anchors_preset(Control.PRESET_BOTTOM_WIDE)
	touch_row.alignment = BoxContainer.ALIGNMENT_CENTER
	touch_row.add_theme_constant_override("separation", 16)
	layer.add_child(touch_row)
	_touch_button(touch_row, "◀", -1.0, 0.0)
	_touch_button(touch_row, "▲", 0.0, 1.0)
	_touch_button(touch_row, "▼", 0.0, -1.0)
	_touch_button(touch_row, "▶", 1.0, 0.0)
	var btn := Button.new()
	btn.text = "Restart"
	btn.custom_minimum_size = Vector2(120, 48)
	btn.pressed.connect(_restart)
	root.add_child(btn)

func _label(parent: Control, text: String) -> Label:
	var l := Label.new()
	l.text = text
	l.add_theme_font_size_override("font_size", 24)
	parent.add_child(l)
	return l

func _set_message(text: String, seconds: float = 2.5) -> void:
	message_label.text = text
	message_timer = seconds

func _restart() -> void:
	get_tree().reload_current_scene()

func _physics_process(delta: float) -> void:
	elapsed += delta
	if message_timer > 0.0:
		message_timer -= delta
		if message_timer <= 0.0 and not delivered:
			message_label.text = DEFAULT_MESSAGE
	if delivered:
		return
	time_left -= delta
	var steer := 0.0
	var lift := 0.0
	if Input.is_action_pressed("ui_left") or Input.is_key_pressed(KEY_A):
		steer -= 1.0
	if Input.is_action_pressed("ui_right") or Input.is_key_pressed(KEY_D):
		steer += 1.0
	if Input.is_action_pressed("ui_up") or Input.is_key_pressed(KEY_W):
		lift += 1.0
	if Input.is_action_pressed("ui_down") or Input.is_key_pressed(KEY_S):
		lift -= 1.0
	steer += touch_steer
	lift += touch_lift
	if smoke:
		var target := Vector3(0, 3, -720)
		for r in rings:
			if not r.passed:
				target = r.node.position
				break
		steer = clamp((target.x - glider.position.x) * 0.3, -1.0, 1.0)
		lift = clamp((target.y - glider.position.y) * 0.3, -1.0, 1.0)
	glider.position.x = clamp(glider.position.x + steer * 10.0 * delta, -14.0, 14.0)
	glider.position.y = clamp(glider.position.y + lift * 6.0 * delta - 0.4 * delta, 1.0, 10.0)
	glider.position.z -= 11.0 * delta
	$Camera3D.position = glider.position + Vector3(0, 3.2, 13.0)
	$Camera3D.look_at(glider.position + Vector3(0, 0.5, -10.0))
	glider.rotation.z = -steer * 0.45
	for r in rings:
		if not r.passed and glider.position.distance_to(r.node.position) < 3.2:
			r.passed = true
			score += 20
			r.node.visible = false
			_set_message("Ring! +20")
		elif not r.passed and not r.missed and glider.position.z < r.node.position.z - 3.2:
			r.missed = true
			_set_message("Ring missed — keep gliding, or tap Restart (R) to retry")
	if glider.position.z <= -714.0 and abs(glider.position.x) < 5.0:
		delivered = true
		score += 50 + int(max(time_left, 0.0))
		_set_message("Delivered! Final score: %d — tap Restart (or press R on keyboard) to fly again" % score, 999.0)
		print("Ridge Relay delivered score=", score)
		if smoke:
			print("Ridge Relay smoke ok score=", score)
			get_tree().quit()
	if Input.is_key_pressed(KEY_R):
		_restart()
	score_label.text = "Score: %d" % score
	timer_label.text = "Time: %d" % int(max(time_left, 0.0))
	if time_left <= 0.0 and not delivered:
		_set_message("Time up. Score: %d — tap Restart (or press R on keyboard) to try again" % score, 999.0)
		if smoke:
			print("Ridge Relay smoke timeout score=", score)
			get_tree().quit()

func _matte(color: Color) -> StandardMaterial3D:
	var m := StandardMaterial3D.new()
	m.albedo_color = color
	m.roughness = 1.0
	m.metallic = 0.0
	m.metallic_specular = 0.15
	return m

func _apply_natural_materials() -> void:
	glider.material_override = _matte(Color(0.68, 0.36, 0.24))
	$Ground.material_override = _matte(Color(0.34, 0.44, 0.28))
	var brass := _matte(Color(0.72, 0.56, 0.30))
	for r in rings:
		r.node.material_override = brass

func _touch_button(parent: Control, text: String, steer_v: float, lift_v: float) -> void:
	var b := Button.new()
	b.text = text
	b.custom_minimum_size = Vector2(72, 72)
	b.button_down.connect(func() -> void:
		touch_steer += steer_v
		touch_lift += lift_v)
	b.button_up.connect(func() -> void:
		touch_steer -= steer_v
		touch_lift -= lift_v)
	parent.add_child(b)

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventScreenDrag:
		touch_steer = clamp(event.relative.x * 0.05, -1.0, 1.0)
		touch_lift = clamp(-event.relative.y * 0.05, -1.0, 1.0)

func _build_scenery() -> void:
	var trunk_m := StandardMaterial3D.new(); trunk_m.albedo_color = Color(0.38,0.29,0.20); trunk_m.roughness=1.0; trunk_m.metallic_specular=0.15
	var leaf_m := StandardMaterial3D.new(); leaf_m.albedo_color = Color(0.24,0.40,0.24); leaf_m.roughness=1.0; leaf_m.metallic_specular=0.15
	var rock_m := StandardMaterial3D.new(); rock_m.albedo_color = Color(0.48,0.47,0.42); rock_m.roughness=1.0; rock_m.metallic_specular=0.1
	var pad_m := StandardMaterial3D.new(); pad_m.albedo_color = Color(0.30,0.52,0.36); pad_m.roughness=1.0; pad_m.metallic_specular=0.15
	$DeliveryPad.material_override = pad_m
	var body := CSGCylinder3D.new(); body.radius=0.45; body.height=2.6; body.rotation_degrees=Vector3(90,0,0); body.material_override=_matte(Color(0.45,0.33,0.22)); glider.add_child(body)
	var fin := CSGBox3D.new(); fin.size=Vector3(0.18,1.1,0.9); fin.position=Vector3(0,0.55,0.9); fin.material_override=_matte(Color(0.85,0.78,0.64)); glider.add_child(fin)
	var patch_cols := [Color(0.38,0.46,0.29), Color(0.30,0.42,0.27), Color(0.45,0.47,0.32), Color(0.52,0.48,0.36)]
	for i in range(90):
		var patch := CSGBox3D.new()
		patch.size = Vector3(7.0 + float(i % 4) * 2.0, 0.06, 10.0)
		patch.position = Vector3(sin(i * 2.7) * 20.0, 0.03, -15.0 - i * 8.0)
		patch.material_override = _matte(patch_cols[i % 4])
		add_child(patch)
	for i in range(60):
		var side := -1.0 if i % 2 == 0 else 1.0
		var tree := CSGCylinder3D.new(); tree.radius=0.35; tree.height=2.2
		tree.position=Vector3(side*(16.0+float(i%5)*3.0),1.1,-20.0-i*12.0); tree.material_override=trunk_m; add_child(tree)
		var top := CSGSphere3D.new(); top.radius=1.8; top.position=tree.position+Vector3(0,2.4,0); top.material_override=leaf_m; add_child(top)
		if i % 6 == 0:
			var hill := CSGSphere3D.new(); hill.radius=14.0; hill.position=Vector3(side*34.0,-6.0,-40.0-i*12.0); hill.material_override=rock_m; add_child(hill)
