extends Node

signal vidas_mudaram(vidas)
signal pontos_mudaram(pontos)
signal sem_vidas
signal inimigos_mudaram(derrotados, total)

const VIDAS_MAX = 3

var personagem := "red"
var vidas := VIDAS_MAX
var pontos := 0
var inimigos_total := 0
var inimigos_derrotados := 0

func reiniciar():
	vidas = VIDAS_MAX
	pontos = 0
	inimigos_total = 0
	inimigos_derrotados = 0

func perder_vida():
	vidas = max(vidas - 1, 0)
	vidas_mudaram.emit(vidas)
	if vidas == 0:
		sem_vidas.emit()

func ganhar_vida():
	vidas = min(vidas + 1, VIDAS_MAX)
	vidas_mudaram.emit(vidas)

func ganhar_pontos(quantidade):
	pontos += quantidade
	pontos_mudaram.emit(pontos)
	
func registrar_inimigo():
	inimigos_total += 1
	inimigos_mudaram.emit(inimigos_derrotados, inimigos_total)

func derrotar_inimigo():
	inimigos_derrotados += 1
	inimigos_mudaram.emit(inimigos_derrotados, inimigos_total)

func todos_derrotados() -> bool:
	return inimigos_derrotados >= inimigos_total
