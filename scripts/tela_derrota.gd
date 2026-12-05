extends CanvasLayer

@onready var tentar_nov_button: TextureButton = $TentarNovButton
@onready var menu_button: TextureButton = $MenuButton
@onready var jogador: AnimatedSprite2D = $Jogador
@onready var perna: AnimatedSprite2D = $Perna

const FRAMES = {
	"red": preload("res://scenes/red_frames.tres"),
	"leaf": preload("res://scenes/leaf_frames.tres"),
}

func _ready():
	hide()
	$Creditos.modulate.a = 0.0

	tentar_nov_button.hide()
	tentar_nov_button.modulate.a = 0.0

	menu_button.hide()
	menu_button.modulate.a = 0.0

	Global.sem_vidas.connect(mostrar)

	tentar_nov_button.pressed.connect(_on_tentar_nov_pressed)

	tentar_nov_button.mouse_entered.connect(_on_hover_entrou.bind(tentar_nov_button))
	tentar_nov_button.mouse_exited.connect(_on_hover_saiu.bind(tentar_nov_button))

	tentar_nov_button.pivot_offset = tentar_nov_button.size / 2.0
	menu_button.pivot_offset = menu_button.size / 2.0

func mostrar():
	jogador.sprite_frames = FRAMES[Global.personagem]
	jogador.flip_h = true
	jogador.play("parado")
	perna.play("andando")
	show()
	get_tree().paused = true
	animar()

func animar():
	var tween = create_tween()
	tween.tween_interval(0.5)
	tween.tween_property(perna, "position:x", 268.0, 2.0)
	tween.tween_callback(perna.play.bind("chutando"))
	tween.tween_interval(0.15)
	tween.tween_callback(jogador.play.bind("pulando"))
	tween.tween_property(jogador, "position", Vector2(560, 20), 0.8).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	tween.parallel().tween_property(jogador, "rotation", TAU * 2, 0.8)
	tween.tween_interval(0.3)
	tween.tween_callback(perna.play.bind("parada"))
	tween.tween_interval(0.5)
	tween.tween_callback(mostrar_botoes)
	tween.tween_property($Creditos, "modulate:a", 1.0, 1.0)
	tween.tween_property(tentar_nov_button, "modulate:a", 1.0, 1.0)
	tween.tween_property(menu_button, "modulate:a", 1.0, 1.0)

func mostrar_botoes():
	tentar_nov_button.show()
	menu_button.show()

func _on_tentar_nov_pressed() -> void:
	get_tree().paused = false
	Global.reiniciar()
	get_tree().change_scene_to_file("res://Telas/faseT.tscn")

func _on_hover_entrou(botao: TextureButton) -> void:
	var tween := create_tween()
	tween.tween_property(botao, "scale", Vector2(1.1, 1.1), 0.1)

func _on_hover_saiu(botao: TextureButton) -> void:
	var tween := create_tween()
	tween.tween_property(botao, "scale", Vector2(1.0, 1.0), 0.1)
