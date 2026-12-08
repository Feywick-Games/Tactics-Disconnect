class_name PushProgress
extends MiniGame

const PUSH_PROGRESS_SCALE: float = 3.5

var _running := false
var _time_progressing : float = 0

@onready
var _push_progress_bar: TextureProgressBar = $HBoxContainer/VBoxContainer/PushProgressBar
@onready
var _push_timer_bar: TextureProgressBar = $HBoxContainer/VBoxContainer/PushProgressTimer

func _ready() -> void:
	hide()
	#start(5)


func start(distance: int) -> void:
	show()
	_running = true
	_push_timer_bar.value = 0
	_push_timer_bar.max_value = 3
	_push_timer_bar.step = .1
	_push_progress_bar.value = 0
	_push_progress_bar.max_value = distance * PUSH_PROGRESS_SCALE
	_time_progressing = 0
	get_viewport().set_input_as_handled()


func _process(delta: float) -> void:
	if _running:
			
		_time_progressing += delta
		
		if _time_progressing > _push_timer_bar.max_value \
		or _push_progress_bar.value >= _push_progress_bar.max_value:
			_end()
			
		_push_timer_bar.value = _time_progressing


func _input(event: InputEvent) -> void:
	if _running:
		if event.is_action_pressed("accept") and not event.is_echo():
			_push_progress_bar.value += 1


func _end() -> void:
	_running = false
	await get_tree().create_timer(1).timeout
	
	if _push_progress_bar.value == _push_progress_bar.max_value:
		ranking = Rank.NICE
	elif _push_progress_bar.value / _push_progress_bar.max_value > .75:
		ranking = Rank.NORMAL
	else:
		ranking = Rank.OOF
	hide()
