extends CharacterBody2D
@export var speed: float = 50.0
var direction: int = 1
@onready var pivot: Node2D = $Pivot
@onready var hitbox: ShapeCast2D = $ShapeCast2D

var dead = false
var hp = 20

var spawn_position: Vector2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	spawn_position = global_position
func take_damageEnemey(amount: int) -> void:
	if dead:
		return
	hp -= amount
	if hp <= 0:
		dead = true
		temp_death()
		await get_tree().create_timer(3).timeout
		respawn()

func temp_death() -> void:
	hide()
	$CollisionShape2D.set_deferred("disabled",true)
func respawn() -> void:
	global_position = spawn_position
	show()
	$CollisionShape2D.set_deferred("disabled",false)
	dead = false
	hp = 20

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
