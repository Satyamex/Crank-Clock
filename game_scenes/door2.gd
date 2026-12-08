extends Area3D

var MAIN_MENU = load("uid://ca4gyngyd5f1j")

func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		call_deferred("change")

func change() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	get_tree().change_scene_to_packed(MAIN_MENU)
