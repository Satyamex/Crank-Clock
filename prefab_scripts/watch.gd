extends Node3D

@export var slow_time: float = 0.1
@export var fast_time: float = 1.5

func change_time() -> void:
	if Input.is_action_just_pressed("fast"):
		Eventbus.time_changed.emit(fast_time)
	elif Input.is_action_just_pressed("slow"):
		Eventbus.time_changed.emit(slow_time)
	elif Input.is_action_just_pressed("normal"):
		Eventbus.time_changed.emit(1.0)

func _process(_delta: float) -> void:
	change_time()
