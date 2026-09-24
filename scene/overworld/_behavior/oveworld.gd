extends Node2D

var player: Character

func _ready() -> void:
	player = $Izzy
	var overworld_state: CharacterOverworldState = player.state_machine.current_state
	overworld_state.overworld_path = $OverworldPath
	player.position = overworld_state.overworld_path.points[GameState.current_overworld_entry]
	var tracking_cam: TrackingCamera = get_viewport().get_camera_2d()
	tracking_cam.bounds = $MapSprite.get_rect()
	tracking_cam.follow(player)
