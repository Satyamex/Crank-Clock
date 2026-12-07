extends Node3D

@export var slow_time: float = 0.5
@export var fast_time: float = 1.5

func change_time() -> void:
	if Input.is_action_just_pressed("fast"):
		Engine.time_scale = fast_time
	elif Input.is_action_just_pressed("slow"):
		Engine.time_scale = slow_time
	elif Input.is_action_just_pressed("normal"):
		Engine.time_scale = 1

func _process(_delta: float) -> void:
	change_time()
