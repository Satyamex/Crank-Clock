extends AnimatableBody3D

func _ready() -> void:
	Eventbus.time_changed.connect(_time_changed)

func _time_changed(time: float) -> void:
	$AnimationPlayer.speed_scale = time
