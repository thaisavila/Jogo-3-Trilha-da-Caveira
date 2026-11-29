extends CanvasLayer

func _ready():
	hide()   # começa escondida

# chamada pela bandeira
func mostrar():
	show()
	$Confetes.emitting = true   # começa a soltar confete
	get_tree().paused = true

func _on_button_pressed():
	get_tree().paused = false  # despausa ANTES de trocar de cena
	get_tree().change_scene_to_file("res://scenes/selecao.tscn")
