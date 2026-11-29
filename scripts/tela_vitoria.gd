extends CanvasLayer

func _ready():
	hide()
	$decolagem/fala.hide()

func mostrar():
	show()
	$Confetes.emitting = true
	get_tree().paused = true
	decolar()

func decolar():
	var tween = create_tween()
	tween.tween_interval(0.5)
	tween.tween_callback($decolagem/fala.show)
	tween.tween_interval(1.5)
	tween.tween_property($decolagem, "position:y", -150.0, 5.0).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)

func _on_button_pressed():
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scenes/selecao.tscn")
