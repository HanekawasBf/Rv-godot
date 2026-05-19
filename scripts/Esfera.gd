extends RigidBody3D

@export var velocidad : float = 10.0

@onready var spring_arm = get_node("/root/Main/SpringArm3D")

var sens = 0.003

func _ready():
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	print("funciona!")

func _input(e):
	if e is InputEventMouseMotion:
		spring_arm.rotation.y -= e.relative.x * sens
		spring_arm.rotation.x -= e.relative.y * sens
		spring_arm.rotation.x = clamp(spring_arm.rotation.x, -0.8, 0.3)

	if e.is_action_pressed("ui_cancel"):
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)

func _physics_process(delta):
	spring_arm.global_position = global_position

	var cam = spring_arm.get_node("Camera3D")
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

	var vel = linear_velocity
	vel.x = clamp(vel.x, -8.0, 8.0)
	vel.z = clamp(vel.z, -8.0, 8.0)
	linear_velocity = vel
