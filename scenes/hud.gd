extends CanvasLayer

@onready var score: Label = $Control/MarginContainer/Score

func _ready():
	add_to_group("hud")

func actualizar_score(cantidad: int):
	$Control/MarginContainer/Score.text = "Score: " + str(cantidad)
