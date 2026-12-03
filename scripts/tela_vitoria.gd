extends CanvasLayer

@onready var menu_button: TextureButton = $MenuButton

func _ready():
	hide()
	$decolagem/fala.hide()
	$Creditos.modulate.a = 0.0
	#	Button:
	menu_button.modulate.a = 0.0
	menu_button.pressed.connect(_on_menu_pressed)
	menu_button.mouse_entered.connect(_on_hover_entrou.bind(menu_button))
	menu_button.mouse_exited.connect(_on_hover_saiu.bind(menu_button))
	menu_button.pivot_offset = menu_button.size / 2.0


func mostrar():
	show()
	$Confetes.emitting = true
	get_tree().paused = true
	decolar()

func decolar():
	var tween = create_tween()
	tween.tween_interval(0.5)
	tween.tween_callback($decolagem/fala.show)
	tween.tween_interval(1.5)
	tween.tween_property($decolagem, "position:y", -150.0, 5.0).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
	tween.tween_property($Creditos, "modulate:a", 1.0, 1.0)
	tween.tween_property(menu_button, "modulate:a", 1.0, 1.0)

func _on_menu_pressed() -> void:
	get_tree().change_scene_to_file("res://Telas/telainicial.tscn")


func _on_hover_entrou(botao: TextureButton) -> void:
	var tween := create_tween()
	tween.tween_property(botao, "scale", Vector2(1.1, 1.1), 0.1)


func _on_hover_saiu(botao: TextureButton) -> void:
	var tween := create_tween()
	tween.tween_property(botao, "scale", Vector2(1.0, 1.0), 0.1)
