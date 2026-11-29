extends CanvasLayer

const CHEIO = preload("res://sprites/coracao_cheio.png")
const VAZIO = preload("res://sprites/coracao_vazio.png")

@onready var coracoes = $Coracoes.get_children()
@onready var label_pontos = $Pontos

func _ready():
	Global.vidas_mudaram.connect(atualizar_vidas)
	Global.pontos_mudaram.connect(atualizar_pontos)
	atualizar_vidas(Global.vidas)
	atualizar_pontos(Global.pontos)

func atualizar_vidas(vidas):
	for i in coracoes.size():
		coracoes[i].texture = CHEIO if i < vidas else VAZIO

func atualizar_pontos(pontos):
	label_pontos.text = "Pontos: %d" % pontos
