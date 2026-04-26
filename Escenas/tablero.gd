extends Node2D

@onready var contenedor = $Sprite2D/ContenedordeCeldas

var turno_de_x = true
var tablero = [0, 0, 0, 0, 0, 0, 0, 0, 0]
var movimientos = 0 # Variable nueva para contar turnos
var juego_terminado = false # Para evitar seguir jugando tras ganar

func _ready():
	# Configuramos las celdas al inicio
	var hijos = contenedor.get_children()
	for i in range(hijos.size()):
		hijos[i].id = i
		hijos[i].celda_tocada.connect(_on_celda_tocada)

func _on_celda_tocada(id):
	if juego_terminado:
		return
		
	var celda = contenedor.get_child(id)
	
	if turno_de_x:
		celda.marcar("x")
		tablero[id] = 1
	else:
		celda.marcar("o")
		tablero[id] = 2
	
	movimientos += 1 # Aumentamos el contador en cada clic válido
	
	if verificar_ganador():
		print("¡Ganó " + ("X" if turno_de_x else "O") + "!")
		juego_terminado = true
	elif movimientos == 9: # Si llegamos a 9 sin ganador
		print("¡Es un empate!")
		juego_terminado = true
	
	turno_de_x = !turno_de_x

func verificar_ganador():
	var patrones = [
		[0,1,2], [3,4,5], [6,7,8], # Horizontales
		[0,3,6], [1,4,7], [2,5,8], # Verticales
		[0,4,8], [2,4,6]           # Diagonales
	]
	for p in patrones:
		if tablero[p[0]] != 0 and tablero[p[0]] == tablero[p[1]] and tablero[p[1]] == tablero[p[2]]:
			return true
	return false
