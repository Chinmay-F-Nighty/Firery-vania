extends CharacterBody2D


const SPEED = 75.0
const JUMP_VELOCITY = -400.0


@export var detection_radius: float = 250.0
@onready var player = get_tree().get_first_node_in_group("Player")


func _physics_process(_delta: float) -> void:
	if not player:
		return
	var distance = global_position.distance_squared_to(player.global_position)
	
	if distance <= detection_radius * detection_radius:
		directionofplayer()
	else: 
		velocity = Vector2.ZERO
	move_and_slide()
		
func directionofplayer() -> void:
	if not player:
		return
	var player_center = player.global_position + Vector2(0,-16.0)
	look_at(player_center)
	var direction = global_position.direction_to(player_center)
	velocity = direction * SPEED
	
	
