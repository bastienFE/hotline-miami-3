class_name Player
extends CharacterBody3D

@onready var joystick: TouchJoystick = $"../HUD/Joystick"

@export var SPEED: float = 20.0
@export var JUMP_HEIGHT: float = 6.0
@export var health: int = 3


@export var attack_fx: PackedScene
var move_velocity: Vector3 = Vector3.ZERO

func take_damage(amount: int, source_position: Vector3) -> void:
	health -= amount
	GameManager.player_life_changed.emit(health)
	
	if health <= 0:
		GameManager.restart.call_deferred()

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventScreenTouch:
		var camera: Camera3D = get_viewport().get_camera_3d()
		var rayOrigin: Vector3 = camera.project_ray_origin(event.position)
		var rayDirection: Vector3 = camera.project_ray_normal(event.position)
		
		var rayEnd: Vector3 = rayOrigin + (rayDirection * 100.0)
		
		var rayRequest: PhysicsRayQueryParameters3D = PhysicsRayQueryParameters3D.create(rayOrigin, rayEnd, 1 | 4)
		var hits: Dictionary = get_world_3d().direct_space_state.intersect_ray(rayRequest)
		
		if !hits.is_empty():
			var hitPosition: Vector3 = hits["position"]
			if hits["collider"] is Enemy:
				hits["collider"].take_damage(1)
				hitPosition = hits["collider"].global_position

			var atkFxInstance: Node3D = attack_fx.instantiate() as Node3D
			atkFxInstance.global_position = hitPosition
			get_tree().current_scene.add_child(atkFxInstance)

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_HEIGHT

	var input_dir: Vector2 = Vector2.ZERO

	if joystick.direction != Vector2.ZERO:
		input_dir = joystick.direction
	else:
		input_dir = Input.get_vector("move_left", "move_right", "move_forward", "move_back")

	var direction: Variant = (transform.basis * Vector3(input_dir.x, 0, input_dir.y))
	
	
	if direction:
		var angle: float = atan2(input_dir.x, input_dir.y)
		$Model.rotation = Vector3(0, lerp_angle($Model.rotation.y, angle, 15 * delta), 0)
		$Model/AnimationTree.set("parameters/conditions/running", true)

		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		$Model/AnimationTree.set("parameters/conditions/running", false)
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)
	


	move_and_slide()
