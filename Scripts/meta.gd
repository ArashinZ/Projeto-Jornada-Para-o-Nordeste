extends Area2D

signal fase_concluida

var concluida := false

func _ready() -> void:
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node2D) -> void:
	if concluida:
		return
	if body.is_in_group("player"):
		concluida = true
		print("Fase concluída!")
		fase_concluida.emit()
