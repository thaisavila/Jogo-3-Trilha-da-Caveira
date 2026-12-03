extends Area2D

func _on_body_entered(body):
	if not body.is_in_group("player"):
		return
	if Global.todos_derrotados():
		get_tree().call_group("tela_vitoria", "mostrar")
	else:
		print("faltam inimigas: ", Global.inimigos_derrotados, "/", Global.inimigos_total)
		get_tree().call_group("hud", "mostrar_aviso", "Acabe com todos os besouros da trilha!")
