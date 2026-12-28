extends Node3D

var glider: Node3D
var score := 0
var time_left := 60.0
var rings: Array = []
var delivered := false
var score_label: Label
var timer_label: Label
var message_label: Label
var smoke := false
var elapsed := 0.0
var touch_steer := 0.0
var touch_lift := 0.0

func _ready() -> void:
	glider = $Glider
	smoke = OS.get_cmdline_user_args().has("smoke")
	_build_rings()
	_build_hud()
	_apply_natural_materials()
	print("Ridge Relay pilot ready")

func _build_rings() -> void:
	for i in range(5):
		var ring := CSGTorus3D.new()
		ring.inner_radius = 1.6
		ring.outer_radius = 2.0
		ring.position = Vector3(sin(i * 1.2) * 5.0, 3.0 + (i % 2) * 1.5, -15.0 - i * 18.0)
		add_child(ring)
		rings.append({"node": ring, "passed": false})
	var pad := CSGCylinder3D.new()
	pad.radius = 4.0
	pad.height = 0.4
	pad.position = Vector3(0, 0.2, -115)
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
	message_label = _label(root, "Glide through rings, land on the pad. Arrows/WASD steer, R restart.")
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

func _restart() -> void:
	get_tree().reload_current_scene()

func _physics_process(delta: float) -> void:
	elapsed += delta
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
		# Auto-fly toward next ring / pad for headless verification.
		var target := Vector3(0, 3, -115)
		for r in rings:
			if not r.passed:
				target = r.node.position
				break
		steer = clamp((target.x - glider.position.x) * 0.3, -1.0, 1.0)
		lift = clamp((target.y - glider.position.y) * 0.3, -1.0, 1.0)
	glider.position.x = clamp(glider.position.x + steer * 10.0 * delta, -14.0, 14.0)
	glider.position.y = clamp(glider.position.y + lift * 6.0 * delta - 0.4 * delta, 1.0, 10.0)
	glider.position.z -= 12.0 * delta
	glider.rotation.z = -steer * 0.45
	for r in rings:
		if not r.passed and glider.position.distance_to(r.node.position) < 2.2:
			r.passed = true
			score += 20
			r.node.visible = false
			message_label.text = "Ring! +20"
	if glider.position.z <= -112.0 and abs(glider.position.x) < 5.0:
		delivered = true
		score += 50 + int(max(time_left, 0.0))
		message_label.text = "Delivered! Final score: %d — press R to restart" % score
		print("Ridge Relay delivered score=", score)
		if smoke:
			print("Ridge Relay smoke ok score=", score)
			get_tree().quit()
	if Input.is_key_pressed(KEY_R):
		_restart()
	score_label.text = "Score: %d" % score
	timer_label.text = "Time: %d" % int(max(time_left, 0.0))
	if time_left <= 0.0 and not delivered:
		message_label.text = "Time up. Score: %d — press R to restart" % score
		if smoke:
			print("Ridge Relay smoke timeout score=", score)
			get_tree().quit()


func _apply_natural_materials() -> void:
	# Natural palette, high roughness — no plastic gloss.
	var copper := StandardMaterial3D.new()
	copper.albedo_color = Color(0.72, 0.46, 0.26)
	copper.roughness = 0.55
	glider.material_override = copper
	var pine := StandardMaterial3D.new()
	pine.albedo_color = Color(0.19, 0.35, 0.30)
	pine.roughness = 0.9
	$Ground.material_override = pine
	var ivory := StandardMaterial3D.new()
	ivory.albedo_color = Color(0.95, 0.93, 0.87)
	ivory.roughness = 0.8
	for r in rings:
		r.node.material_override = ivory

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
