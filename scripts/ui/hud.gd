extends CanvasLayer
## Ridge Relay HUD (Shizuka). Drop-in overlay for Nobita's main scene:
## reads score / time_left / message_label from the bound game node,
## hides the prototype HUD layer, and wires pause + restart.
## Touch-drag steering stays in the game scene; this HUD never blocks
## the centre of the screen (mouse_filter = ignore on labels/panels).

signal restart_pressed
signal pause_pressed

var bound_game: Node = null
var _last_score := 0
var _proto_hidden := false

@onready var score_label: Label = $TopBar/ScorePanel/ScoreLabel
@onready var timer_label: Label = $TopBar/TimerPanel/TimerLabel
@onready var message_label: Label = $MessageLabel
@onready var pop_label: Label = $PopLabel

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	$TopBar/PauseButton.pressed.connect(_on_pause)
	$RestartButton.pressed.connect(_on_restart)
	pop_label.modulate.a = 0.0

func bind_game(game: Node) -> void:
	bound_game = game

func set_score(value: int) -> void:
	score_label.text = "Score  %d" % value
	if value > _last_score:
		_pop("+%d" % (value - _last_score))
	_last_score = value

func set_time(seconds: float) -> void:
	timer_label.text = "%d s" % int(maxf(seconds, 0.0))

func set_message(text: String) -> void:
	message_label.text = text

func _process(_delta: float) -> void:
	if bound_game == null:
		return
	if not _proto_hidden:
		for child in bound_game.get_children():
			if child is CanvasLayer and child != self:
				child.visible = false
		_proto_hidden = true
	var score_value = bound_game.get("score")
	if score_value != null:
		set_score(int(score_value))
	var time_value = bound_game.get("time_left")
	if time_value != null:
		set_time(float(time_value))
	var proto_message = bound_game.get("message_label")
	if proto_message is Label:
		set_message(proto_message.text)

func _pop(text: String) -> void:
	pop_label.text = text
	pop_label.modulate.a = 1.0
	var tween := create_tween()
	tween.tween_property(pop_label, "modulate:a", 0.0, 0.9)

func _on_restart() -> void:
	restart_pressed.emit()
	get_tree().paused = false
	if bound_game != null and bound_game.has_method("_restart"):
		bound_game.call("_restart")
	else:
		get_tree().reload_current_scene()

func _on_pause() -> void:
	pause_pressed.emit()
	get_tree().paused = not get_tree().paused
	$TopBar/PauseButton.text = "Resume" if get_tree().paused else "Pause"
