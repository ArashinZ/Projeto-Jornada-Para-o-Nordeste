extends CanvasLayer

@onready var label_pontos: Label = $ColorRect/VBoxContainer/LabelPontosFinal

func _ready() -> void:
	visible = false
	$ColorRect/VBoxContainer/BotaoSair.pressed.connect(_on_sair)

func mostrar():
	label_pontos.text = "Pontuação: %d" % Global.pontos
	visible = true
	get_tree().paused = true

func _on_sair():
	get_tree().quit()
