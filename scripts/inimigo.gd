extends CharacterBody2D

@export var velocidade := 30.0
@export var cai_das_bordas := false
@export var alcance_chute := 50.0
@export var tempo_recarga := 1.2

var morto := false
var chutando := false
var pode_chutar := true
var direcao := -1
var gravidade = ProjectSettings.get_setting("physics/2d/default_gravity")

@onready var anim = $AnimatedSprite2D
@onready var detector = $DetectorBorda
@onready var hitbox = $Hitbox
@onready var forma_chute = $Hitbox/CollisionShape2D

func _ready():
	Global.registrar_inimigo()
	hitbox.monitoring = false
	atualizar_lado()

func _physics_process(delta):
	if not is_on_floor():
		velocity.y += gravidade * delta

	if chutando:
		velocity.x = 0
		move_and_slide()
		return

	velocity.x = direcao * velocidade
	move_and_slide()

	if is_on_wall():
		virar()
	elif is_on_floor() and not cai_das_bordas and not detector.is_colliding():
		virar()

	anim.play("andando")

	if pode_chutar and jogador_na_frente():
		chutar()

func jogador_na_frente() -> bool:
	var jogador = get_tree().get_first_node_in_group("player")
	if jogador == null:
		return false
	var dx = jogador.global_position.x - global_position.x
	var dy = abs(jogador.global_position.y - global_position.y)
	return sign(dx) == direcao and abs(dx) <= alcance_chute and dy < 20

func chutar():
	chutando = true
	pode_chutar = false
	anim.play("chutando")
	hitbox.set_deferred("monitoring", true)
	get_tree().create_timer(0.5).timeout.connect(terminar_chute)

func terminar_chute():
	if morto:
		return
	hitbox.set_deferred("monitoring", false)
	chutando = false
	get_tree().create_timer(tempo_recarga).timeout.connect(recarregar)

func recarregar():
	pode_chutar = true

func virar():
	direcao *= -1
	atualizar_lado()

func atualizar_lado():
	anim.flip_h = direcao < 0
	detector.position.x = abs(detector.position.x) * direcao
	forma_chute.position.x = abs(forma_chute.position.x) * direcao

func _on_hurtbox_body_entered(body):
	if morto:
		return
	if body.is_in_group("player") and body.velocity.y > 0:
		morrer()
		body.quicar()

func _on_hitbox_body_entered(body):
	if morto:
		return
	if body.is_in_group("player"):
		body.tomar_dano(global_position.x)

func morrer():
	morto = true
	Global.ganhar_pontos(100)
	Global.derrotar_inimigo()
	set_physics_process(false)
	$Hurtbox.set_deferred("monitoring", false)
	$Hitbox.set_deferred("monitoring", false)
	$CollisionShape2D.set_deferred("disabled", true)
	anim.play("morreu")
	anim.flip_v = true
	var tween = create_tween()
	tween.tween_property(anim, "modulate:a", 0.0, 0.4)
	tween.tween_callback(queue_free)
