extends CanvasLayer

const FRAMES = {
	"red": preload("res://scenes/red_frames.tres"),
	"leaf": preload("res://scenes/leaf_frames.tres"),
}

func _ready():
	hide()
	$decolagem/fala.hide()
	$Creditos.modulate.a = 0.0
	$Button.modulate.a = 0.0
	$Button.disabled = true
	Global.sem_vidas.connect(mostrar)

func mostrar():
	$Jogador.sprite_frames = FRAMES[Global.personagem]
	$Jogador.play("parado")
	show()
	get_tree().paused = true
	animar()

func animar():
	var tween = create_tween()
	tween.tween_interval(0.5)
	tween.tween_callback($decolagem/fala.show)
	tween.tween_interval(2.0)
	tween.tween_property($decolagem, "position:y", -150.0, 5.0).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
	tween.tween_property($Creditos, "modulate:a", 1.0, 1.0)
	tween.tween_property($Button, "modulate:a", 1.0, 0.5)
	tween.tween_callback(func(): $Button.disabled = false)

func _on_button_pressed():
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scenes/selecao.tscn")
