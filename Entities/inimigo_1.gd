extends CharacterBody2D

const SPEED = 80.0

@export var pontos := 100
var direcao := -1
var morto := false

@onready var anim: AnimatedSprite2D = $AnimatedSprite2D
@onready var area_corpo: Area2D = $AreaCorpo
@onready var area_cabeca: Area2D = $AreaCabeca

func _ready() -> void:
	area_cabeca.body_entered.connect(_on_cabeca_entrou)

func _physics_process(delta: float) -> void:
	if morto:
		return 
		
	# Gravidade
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Vira quando bate numa parede
	if is_on_wall():
		direcao *= -1
		

	velocity.x = direcao * SPEED
	anim.flip_h = direcao < 0  # se ele olhar para o lado errado, troque para direcao < 0
	anim.play("andando")
	move_and_slide()

	# Tira vida do jogador se estiver encostando
	for corpo in area_corpo.get_overlapping_bodies():
		if corpo.has_method("perder_vida"):
			add_collision_exception_with(corpo)
			corpo.perder_vida()
			

func _on_cabeca_entrou(corpo: Node2D) -> void:
	if morto:
		return
	if corpo.is_in_group("player"):
		corpo.quicar()
		morrer()

func morrer() -> void:
	morto = true
	Global.pontos += pontos
	queue_free()
