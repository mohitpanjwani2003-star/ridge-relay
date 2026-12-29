extends Control
## Ridge Relay home screen (Shizuka). Play loads Nobita's main scene and
## attaches Shizuka's HUD to it, so his gameplay code stays untouched.

var sound_on := true

func _ready() -> void:
	$Panel/VBox/PlayButton.pressed.connect(_on_play)
	$Panel/VBox/HowButton.pressed.connect(_on_how)
	$Panel/VBox/SoundButton.pressed.connect(_on_sound)
	$HowPanel/VBox/CloseButton.pressed.connect(func() -> void: _set_how(false))
	$HowPanel.visible = false
	get_viewport().size_changed.connect(_layout)
	_layout()

func _layout() -> void:
	var vw := get_viewport_rect().size.x
	var small := vw < 600.0
	$Title.add_theme_font_size_override("font_size", 42 if small else 56)
	$Subtitle.add_theme_font_size_override("font_size", 19 if small else 22)
	var panel_w := minf(340.0, vw - 32.0)
	$Panel.offset_left = -panel_w * 0.5
	$Panel.offset_right = panel_w * 0.5
	var how_w := minf(420.0, vw - 32.0)
	$HowPanel.offset_left = -how_w * 0.5
	$HowPanel.offset_right = how_w * 0.5

func _on_play() -> void:
	get_tree().change_scene_to_file("res://scenes/main.tscn")

func _set_how(open: bool) -> void:
	$HowPanel.visible = open
	$Panel.visible = not open
	$Subtitle.visible = not open

func _on_how() -> void:
	_set_how(not $HowPanel.visible)

func _on_sound() -> void:
	sound_on = not sound_on
	$Panel/VBox/SoundButton.text = "Sound: On" if sound_on else "Sound: Off"
