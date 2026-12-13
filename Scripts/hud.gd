extends CanvasLayer

@export var textura_cheio: Texture2D   # coração cheio
@export var textura_vazio: Texture2D   # coração vazio (opcional)
@export var vidas_maximas := 5
@onready var label: Label = $Vidas/Label
@onready var container: HBoxContainer = $Vidas
@onready var label_pontos: Label = $LabelPontos

func atualizar_vidas(vidas: int) -> void:
	for filho in container.get_children():
		if filho is TextureRect:
			filho.queue_free()

	for i in vidas_maximas:
		var icone := TextureRect.new()
		icone.texture = textura_cheio if i < vidas else textura_vazio
		
		icone.custom_minimum_size = Vector2(64, 64)
		icone.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		icone.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		container.add_child(icone)
	
	
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	label.text = "Vidas:"
	var player = get_tree().get_first_node_in_group("player")
	print("Player encontrado: ", player)
	print("Nós no grupo: ", get_tree().get_nodes_in_group("player"))
	player.vidas_mudaram.connect(atualizar_vidas)
	atualizar_vidas(player.vidas)
	
	label.add_theme_color_override("font_color", Color.WHITE)
	label.add_theme_color_override("font_outline_color", Color.BLACK)
	label.add_theme_constant_override("outline_size", 4)
	
	label_pontos.text = "Pontos: %d" % Global.pontos
	Global.pontos_mudaram.connect(_atualizar_pontos)
	
func _atualizar_pontos(valor):
	label_pontos.text = "Pontos: %d" % valor
	
