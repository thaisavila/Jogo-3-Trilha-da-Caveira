extends Area2D

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	#score_label.text = "0"


func _on_body_entered(body: Node2D) -> void:
	Global.ganhar_pontos(25)
	queue_free()
