extends CanvasLayer


@onready var label_pontos: Label = $ColorRect/VBoxContainer/LabelPontosFinal


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
	$ColorRect/VBoxContainer/LabelPontosFinal.text = "Pontuação: %d" % Global.pontos
	visible = false
	$ColorRect/VBoxContainer/BotaoReiniciar.pressed.connect(_on_reiniciar)
	$ColorRect/VBoxContainer/BotaoSair.pressed.connect(_on_sair)

func mostrar():
	label_pontos.text = "Pontuação: %d" % Global.pontos
	visible = true
	get_tree().paused = true

func _on_reiniciar():
	Global.pontos = 0
	get_tree().paused = false
	get_tree().reload_current_scene()

func _on_sair():
	get_tree().quit()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	pass
