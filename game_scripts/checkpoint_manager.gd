extends Node3D

@onready var player_body: CharacterBody3D = $"../player/player_body"
var check_pos: Vector3

func _ready() -> void:
	check_pos = player_body.global_position
	Eventbus.player_died.connect(_player_died)

func _player_died() -> void:
	player_body.global_position = check_pos
