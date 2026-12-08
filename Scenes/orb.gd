extends Area3D

@export var detection_radius: float = 5.0
@export var speed: float = 5.0

var is_attracted: bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	var player: Node3D = get_tree().get_first_node_in_group("player")
	var directionPlayer: Vector3 = player.direction
	
	
