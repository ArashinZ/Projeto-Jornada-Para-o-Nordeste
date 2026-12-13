extends Node

signal pontos_mudaram(valor)

var pontos := 0:
	set(v):
		pontos = v
		pontos_mudaram.emit(pontos)
