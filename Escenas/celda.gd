extends Area2D

signal celda_tocada(id) # Avisaremos al tablero qué celda se tocó
var ocupada = false
var id = 0 # Le asignaremos un número del 0 al 8

func _input_event(_viewport, event, _shape_idx):
	# Detecta el clic del ratón
	if event is InputEventMouseButton and event.pressed and not ocupada:
		emit_signal("celda_tocada", id)

func marcar(tipo: String):
	ocupada = true
	# Recuerda que 'tipo' recibe "x" o "o" desde el tablero
	$AnimatedSprite2D.play(tipo)
