class_name CharacterOverworldState
extends State

const SNAP_DISTANCE: float = 1

var _character: Character
var overworld_path: OverworldPath
var neighbor_right: int = -1
var neighbor_left: int  = -1
var current_entry: int
var target_entry: int
var moving: bool = false


func enter() -> void:
	_character = state_machine.state_owner as Character
	current_entry = GameState.current_overworld_entry
	target_entry = current_entry
	await state_machine.state_owner.owner.ready
	_character.sub_pixel_position = _character.global_position
	get_neighboring_points()


func update(_delta : float) -> State:
	if not moving:
		if Input.is_action_just_pressed("move_left") and neighbor_left != -1:
			target_entry = neighbor_left
			current_entry -= 1
			moving = true
		elif Input.is_action_just_pressed("move_right") and neighbor_right != -1:
			target_entry = neighbor_right
			current_entry += 1
			moving = true
	return


func physics_update(delta : float) -> State:
	if overworld_path.points[current_entry].distance_to(_character.global_position) > SNAP_DISTANCE:
		var dir = (overworld_path.points[current_entry] - _character.global_position).normalized()
		_character.sub_pixel_position += dir * Global.PLAYER_SPEED * delta
		_character.global_position = _character.sub_pixel_position.round()
	if not overworld_path.points[current_entry].distance_to(_character.global_position) > SNAP_DISTANCE and target_entry != current_entry:
		if target_entry < current_entry:
			current_entry -= 1
		else:
			current_entry += 1
		if target_entry == current_entry:
			get_neighboring_points()
			moving = false
	return


func get_neighboring_points() -> void:
	var entry_indices: Array[int] = overworld_path.overworld_entries.keys()
	entry_indices.sort()
	var current_idx: int = entry_indices.find(current_entry)
	neighbor_left = -1
	neighbor_right = -1
	if current_idx > 0:
		neighbor_left = entry_indices[current_idx - 1]
	if  current_idx < entry_indices.size() - 1:
		neighbor_right = entry_indices[current_idx + 1]
