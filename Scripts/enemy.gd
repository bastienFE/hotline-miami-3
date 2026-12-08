class_name Enemy
extends CharacterBody3D


@export var SPEED: float = 500.0
@export var health: int = 1

@onready var model: KenneyCharacter = $Model
@onready var player: CharacterBody3D = get_tree().get_first_node_in_group("player")

var can_follow: bool = false

func _ready() -> void:
	$Hitbox.body_entered.connect(_on_hitbox_body_entered)
	
	var scale_tween: Tween = create_tween()
	model.scale = Vector3(0.1, 0.1, 0.1)
	scale_tween.tween_property(model, "scale", Vector3.ONE, 1.0).set_trans(Tween.TRANS_BOUNCE)
	scale_tween.tween_callback(on_end_spawn)

func on_end_spawn() -> void:
	can_follow = true
	$Model/AnimationTree.set("parameters/conditions/running", true)

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

	
	var playerPos: Vector3 = player.global_position
	
	var direction: Vector3 = playerPos - global_position
	direction = direction.normalized()

	if can_follow:
		velocity.x = direction.x * SPEED * delta
		velocity.z = direction.z * SPEED * delta

	model.look_at(Vector3(playerPos.x, 0, playerPos.z))
	model.rotate_y(PI)

	move_and_slide()

func _on_hitbox_body_entered(body: Node3D) -> void:
	if body.is_in_group("player") && can_follow:
		body.take_damage(1, global_position)
		queue_free()

func take_damage(amount: int) -> void:
	health -= amount
	
	if health <= 0:
		GameManager.add_score(1)
		queue_free()
