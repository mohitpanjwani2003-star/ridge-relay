extends Control
## Ridge Relay home screen (Shizuka). Play loads Nobita's main scene and
## attaches Shizuka's HUD to it, so his gameplay code stays untouched.

var sound_on := true

func _ready() -> void:
	$Panel/VBox/PlayButton.pressed.connect(_on_play)
	$Panel/VBox/HowButton.pressed.connect(_on_how)
	$Panel/VBox/SoundButton.pressed.connect(_on_sound)
	$HowPanel.visible = false

func _on_play() -> void:
	var game: Node = load("res://scenes/main.tscn").instantiate()
	var hud: Node = load("res://scenes/ui/hud.tscn").instantiate()
	game.add_child(hud)
	hud.call("bind_game", game)
	get_tree().root.add_child(game)
	queue_free()

func _on_how() -> void:
	$HowPanel.visible = not $HowPanel.visible

func _on_sound() -> void:
	sound_on = not sound_on
	$Panel/VBox/SoundButton.text = "Sound: On" if sound_on else "Sound: Off"
