extends RigidBody3D

@export var velocidad : float = 10.0

# la camara esta fija en la escena, no sigue a la esfera todavia
@onready var cam = get_node("/root/Main/Camera3D")

func _ready():
	print("funciona!")

func _physics_process(delta):
	var dir = Vector3.ZERO

	if Input.is_action_pressed("move_forward"):
		dir -= cam.global_transform.basis.z
	if Input.is_action_pressed("move_back"):
		dir += cam.global_transform.basis.z
	if Input.is_action_pressed("move_left"):
		dir -= cam.global_transform.basis.x
	if Input.is_action_pressed("move_right"):
		dir += cam.global_transform.basis.x

	dir.y = 0
	dir = dir.normalized()

	if dir != Vector3.ZERO:
		apply_central_force(dir * velocidad)

	# esto evita que la esfera acelere infinito
	var vel = linear_velocity
	vel.x = clamp(vel.x, -8.0, 8.0)
	vel.z = clamp(vel.z, -8.0, 8.0)
	linear_velocity = vel
