extends CharacterBody2D

@export var velocidade := 30.0
@export var cai_das_bordas := false

var morto := false
var direcao := -1
var gravidade = ProjectSettings.get_setting("physics/2d/default_gravity")

@onready var anim = $AnimatedSprite2D
@onready var detector = $DetectorBorda

func _ready():
	Global.registrar_inimigo()
	atualizar_lado()

func _physics_process(delta):
	if not is_on_floor():
		velocity.y += gravidade * delta

	velocity.x = direcao * velocidade
	move_and_slide()

	if is_on_wall():
		virar()
	elif is_on_floor() and not cai_das_bordas and not detector.is_colliding():
		virar()

	anim.play("andando")

func virar():
	direcao *= -1
	atualizar_lado()

func atualizar_lado():
	anim.flip_h = direcao < 0
	detector.position.x = abs(detector.position.x) * direcao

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
