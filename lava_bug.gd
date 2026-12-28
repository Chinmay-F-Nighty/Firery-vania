extends CharacterBody2D
@export var speed: float = 50.0
var direction: int = 1
@onready var pivot: Node2D = $Pivot
@onready var hitbox: ShapeCast2D = $ShapeCast2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta
		
	velocity.x = direction * speed
	
	move_and_slide()
	
	if is_on_wall():
		direction *= -1
		pivot.scale.x = direction
		hitbox.position.x *= -1
		hitbox.target_position.x *= -1
