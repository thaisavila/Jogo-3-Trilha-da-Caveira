extends Area2D

func _on_body_entered(body):
	if body.is_in_group("player"):
		# chama a função "mostrar" em todo nó do grupo "tela_vitoria"
		get_tree().call_group("tela_vitoria", "mostrar")
