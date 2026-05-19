extends Area3D

@export_enum("grupo", "clase", "layer") var metodo = "grupo"

var t : float = 0.0

func _ready():
	add_to_group("monedas")
	body_entered.connect(_on_body_entered)
	print("coin lista, metodo: ", metodo)

func _process(delta):
	t += delta
	rotation.y = t * 2.0
	position.y = 0.5 + sin(t * 2.0) * 0.1

func _on_body_entered(cuerpo):
	match metodo:
		"grupo":
			_por_grupo(cuerpo)
		"clase":
			_por_clase(cuerpo)
		"layer":
			_por_layer(cuerpo)

func _por_grupo(cuerpo):
	if cuerpo.is_in_group("jugador"):
		_recoger()

func _por_clase(cuerpo):
	if cuerpo is RigidBody3D:
		if cuerpo.name == "Esfera":
			_recoger()

func _por_layer(cuerpo):
	if cuerpo.collision_layer & 2:
		_recoger()

func _recoger():
	print("moneda recogida")
	var managers = get_tree().get_nodes_in_group("game_manager")
	if managers.size() > 0:
		managers[0].sumar_moneda()
	queue_free()
