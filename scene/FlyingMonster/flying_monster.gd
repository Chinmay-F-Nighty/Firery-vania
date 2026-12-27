extends CharacterBody2D


const SPEED = 50.0
const JUMP_VELOCITY = -400.0


@export var detection_radius: float = 200.0
@onready var player = get_tree().get_first_node_in_group("Player")


func _physics_process(delta: float) -> void:
	if not player:
		return
	var distance = global_position.distance_squared_to(player.global_position)
	if distance <= detection_radius * detection_radius:
		directionofplayer(delta)
		
func directionofplayer(delta: float) -> void:
	if not player:
		return
	var player_center = player.global_position + Vector2(0,-8.0)
	look_at(player_center)
	var direction = global_position.direction_to(player_center)
	global_position += direction * SPEED* delta
	
	
