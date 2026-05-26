extends Node3D

var monedas = 0

@onready var hud = $Esfera/Hud

func _ready():
	add_to_group("game_manager")
	var esfera = $Esfera
	if esfera:
		esfera.add_to_group("jugador")

func sumar_moneda():
	monedas += 1
	print("monedas: ", monedas)
	hud.actualizar_score(monedas)
	if monedas >= 3:
		print("las recogiste todas!")
