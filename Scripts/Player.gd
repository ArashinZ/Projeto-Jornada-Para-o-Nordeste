extends CharacterBody2D

signal vidas_mudaram(vidas_atuais: int)
signal morreu

@onready var anim: AnimatedSprite2D = $AnimatedSprite2D

const SPEED = 200.0
const JUMP_VELOCITY = -500.0

const VIDAS_INICIAIS := 5
const VIDAS_MAXIMAS := 5

var vidas := VIDAS_INICIAIS
var invencivel := false


func _ready() -> void:
	vidas_mudaram.emit(vidas)  # atualiza a HUD no início


func _physics_process(delta: float) -> void:
	# Gravidade
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Pulo
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Movimento horizontal
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	# Direção do sprite (vale no chão e no ar)
	if direction > 0:
		anim.flip_h = false
	elif direction < 0:
		anim.flip_h = true

	# Qual animação tocar
	if not is_on_floor():
		anim.play("pulando")
	elif direction != 0:
		anim.play("andando")
	else:
		anim.play("parado")

	move_and_slide()


func perder_vida() -> void:
	if invencivel:
		return
	vidas = max(0, vidas - 1)
	vidas_mudaram.emit(vidas)
	if vidas == 0:
		morreu.emit()
	else:
		_ficar_invencivel()


func ganhar_vida() -> void:
	vidas = min(VIDAS_MAXIMAS, vidas + 1)
	vidas_mudaram.emit(vidas)


func _ficar_invencivel() -> void:
	invencivel = true
	# Pisca o sprite durante a invencibilidade
	var tween := create_tween().set_loops(6)
	tween.tween_property(anim, "modulate:a", 0.3, 0.125)
	tween.tween_property(anim, "modulate:a", 1.0, 0.125)
	await get_tree().create_timer(1.5).timeout
	invencivel = false
	anim.modulate.a = 1.0
	
func quicar() -> void:
	velocity.y = -300
	
