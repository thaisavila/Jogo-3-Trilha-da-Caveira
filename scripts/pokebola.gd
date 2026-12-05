extends Area2D

var coletada := false

func _ready():
	var tween = create_tween().set_loops()
	tween.tween_property($Sprite2D, "position:y", -3.0, 0.6).set_trans(Tween.TRANS_SINE)
	tween.tween_property($Sprite2D, "position:y", 0.0, 0.6).set_trans(Tween.TRANS_SINE)

func _on_body_entered(body):
	if coletada or not body.is_in_group("player"):
		return
	if Global.vidas >= Global.VIDAS_MAX:
		return
	coletada = true
	Global.ganhar_vida()
	body.tocar_coleta()
	set_deferred("monitoring", false)
	var tween = create_tween()
	tween.tween_property(self, "scale", Vector2(1.5, 1.5), 0.15)
	tween.parallel().tween_property(self, "modulate:a", 0.0, 0.15)
	tween.tween_callback(queue_free)
