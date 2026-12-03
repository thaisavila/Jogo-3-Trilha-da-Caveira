extends CanvasLayer

@onready var tentar_nov_button: TextureButton = $TentarNovButton
@onready var menu_button: TextureButton = $MenuButton

const FRAMES = {
	"red": preload("res://scenes/red_frames.tres"),
	"leaf": preload("res://scenes/leaf_frames.tres"),
}

func _ready():
	hide()
	$decolagem/fala.hide()
	$Creditos.modulate.a = 0.0

	tentar_nov_button.hide()
	tentar_nov_button.modulate.a = 0.0

	menu_button.hide()
	menu_button.modulate.a = 0.0

	Global.sem_vidas.connect(mostrar)

	tentar_nov_button.pressed.connect(_on_tentar_nov_pressed)
	menu_button.pressed.connect(_on_menu_pressed)

	tentar_nov_button.mouse_entered.connect(_on_hover_entrou.bind(tentar_nov_button))
	tentar_nov_button.mouse_exited.connect(_on_hover_saiu.bind(tentar_nov_button))

	menu_button.mouse_entered.connect(_on_hover_entrou.bind(menu_button))
	menu_button.mouse_exited.connect(_on_hover_saiu.bind(menu_button))

	tentar_nov_button.pivot_offset = tentar_nov_button.size / 2.0
	menu_button.pivot_offset = menu_button.size / 2.0

func mostrar():
	show()
	get_tree().paused = true
	animar()

func animar():
	var tween = create_tween()
	tween.tween_interval(0.5)
	tween.tween_callback($decolagem/fala.show)
	tween.tween_interval(2.0)
	tween.tween_property($decolagem, "position:y", -150.0, 5.0).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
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

func _on_menu_pressed() -> void:
	get_tree().paused = false
	Global.reiniciar()
	get_tree().change_scene_to_file("res://Telas/telainicial.tscn")

func _on_hover_entrou(botao: TextureButton) -> void:
	var tween := create_tween()
	tween.tween_property(botao, "scale", Vector2(1.1, 1.1), 0.1)

func _on_hover_saiu(botao: TextureButton) -> void:
	var tween := create_tween()
	tween.tween_property(botao, "scale", Vector2(1.0, 1.0), 0.1)
