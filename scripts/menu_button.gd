extends TextureButton

func _ready() -> void:
	pressed.connect(_on_pressed)
	mouse_entered.connect(_on_hover_entrou)
	mouse_exited.connect(_on_hover_saiu)

	pivot_offset = size / 2.0

func _on_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://Telas/telainicial.tscn")

func _on_hover_entrou() -> void:
	var tween := create_tween()
	tween.tween_property(self, "scale", Vector2(1.1, 1.1), 0.1)

func _on_hover_saiu() -> void:
	var tween := create_tween()
	tween.tween_property(self, "scale", Vector2(1.0, 1.0), 0.1)
