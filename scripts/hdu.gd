extends CanvasLayer

const CHEIO = preload("res://sprites/coracao_cheio.png")
const VAZIO = preload("res://sprites/coracao_vazio.png")

@onready var coracoes = $Coracoes.get_children()
@onready var label_pontos = $Pontos
@onready var label_inimigos = $Inimigos
@onready var label_aviso = $Aviso

func _ready():
	label_aviso.hide()
	Global.vidas_mudaram.connect(atualizar_vidas)
	Global.pontos_mudaram.connect(atualizar_pontos)
	Global.inimigos_mudaram.connect(atualizar_inimigos)
	atualizar_vidas(Global.vidas)
	atualizar_pontos(Global.pontos)
	atualizar_inimigos(Global.inimigos_derrotados, Global.inimigos_total)

func atualizar_vidas(vidas):
	for i in coracoes.size():
		coracoes[i].texture = CHEIO if i < vidas else VAZIO

func atualizar_pontos(pontos):
	label_pontos.text = "Pontos: %d" % pontos

func atualizar_inimigos(derrotados, total):
	label_inimigos.text = "Inimigos: %d/%d" % [derrotados, total]
	if total > 0 and derrotados == total:
		mostrar_aviso("Bandeira liberada!")

func mostrar_aviso(texto):
	label_aviso.text = texto
	label_aviso.show()
	await get_tree().create_timer(2.0).timeout
	label_aviso.hide()
