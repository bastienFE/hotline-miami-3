extends Camera3D

@onready var player: CharacterBody3D = $"../Player"

var original_direction: Vector3

func _ready() -> void:
	original_direction = global_position - player.global_position

func _process(delta: float) -> void:
	position.x = lerp(position.x, player.position.x, 5 * delta)
	position.z = lerp(position.z, player.position.z + 10, 5 * delta)
	# c'est fait exprès que la caméra bouge pas quand on saute
