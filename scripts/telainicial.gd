extends Control

const CONFIGURACOES = preload("res://Telas/configuracoes.tscn")

@onready var botao_play: TextureButton = $PlayButton

func _ready() -> void:
	botao_play.pressed.connect(_on_play_pressionado)

	botao_play.mouse_entered.connect(_on_mouse_entrou)
	botao_play.mouse_exited.connect(_on_mouse_saiu)

	botao_play.pivot_offset = botao_play.size / 2.0

	$BotaoConfig.pressed.connect(abrir_configuracoes)

func _on_mouse_entrou() -> void:
	botao_play.scale = Vector2(1.1, 1.1)

func _on_mouse_saiu() -> void:
	botao_play.scale = Vector2(1.0, 1.0)

func _on_play_pressionado() -> void:
	get_tree().change_scene_to_file("res://Telas/selecao.tscn")

func abrir_configuracoes() -> void:
	add_child(CONFIGURACOES.instantiate())
