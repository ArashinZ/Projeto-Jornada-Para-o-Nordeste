extends Node2D

@onready var jogador = $player
@onready var game_over = $GameOver
@onready var fase_concluida = $FaseConcluida
@onready var meta = $Meta

var fase_encerrada := false

func _ready() -> void:
	jogador.morreu.connect(_on_jogador_morreu)
	meta.fase_concluida.connect(_on_fase_completa)

func _on_jogador_morreu() -> void:
	if fase_encerrada:
		return
	fase_encerrada = true
	game_over.mostrar()

func _on_fase_completa() -> void:
	if fase_encerrada:
		return
	fase_encerrada = true
	fase_concluida.mostrar()
	
