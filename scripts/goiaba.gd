extends Area2D

func _ready() -> void:
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node2D) -> void:
	if not body.is_in_group("player"):
		return
	if Global.vidas < Global.VIDAS_MAX:
		Global.ganhar_vida()
	Global.ganhar_pontos(25)
	body.tocar_coleta()
	queue_free()
