extends Area3D

var lvl3 = load("res://game_scenes/lvl_03.scn")

func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		call_deferred("change")

func change() -> void:
	get_tree().change_scene_to_packed(lvl3)
