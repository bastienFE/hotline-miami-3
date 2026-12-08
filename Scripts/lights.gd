extends Node3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$SpotLight3D.rotate_y(PI / 16)
	$SpotLight3D2.rotate_y(PI / 16)
