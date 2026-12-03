extends Control

func _on_botao_red_pressed():
	Global.personagem = "red"
	Global.reiniciar()
	get_tree().change_scene_to_file("res://Telas/faseT.tscn")

func _on_botao_leaf_pressed():
	Global.personagem = "leaf"
	Global.reiniciar()
	get_tree().change_scene_to_file("res://Telas/faseT.tscn")
