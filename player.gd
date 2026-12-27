extends CharacterBody2D
@onready var attack_hitbox: ShapeCast2D = $Attack/AttackHitbox
@onready var attack: Node2D = $Attack
const SPEED = 150.0
const JUMP_VELOCITY = -300.0
var facing_direction = 1

const wall_pushback = 150
var wall_jump_amount = 3
var wall_slide_speed = 50


func _physics_process(delta: float) -> void:
	
	# Add the gravity.
	if is_on_floor(): 
		wall_jump_amount = 3
		wall_slide_speed = 50
	else:
		velocity += get_gravity() * delta

	#Wall-Sliding
	if is_on_wall_only() and velocity.y > 0:
		velocity.y = min(velocity.y,wall_slide_speed)
	
	# Handle jump And WallJump.
	if Input.is_action_just_pressed("jump"):
		if is_on_floor():
			velocity.y = JUMP_VELOCITY
				
		elif is_on_wall_only() and wall_jump_amount > 0:
			var wall_normal := get_wall_normal()
			velocity.y = JUMP_VELOCITY
			velocity.x = wall_normal.x * wall_pushback
			wall_jump_amount -= 1
			
			if wall_jump_amount == 0:
				wall_slide_speed = 200
		

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("left", "right")
	if direction:
		facing_direction = sign(direction)
		velocity.x = move_toward(velocity.x,direction * SPEED,20.0)
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	Attack()
	move_and_slide()

func Attack() -> void:
	attack.scale.x = facing_direction 
	
	if Input.is_action_pressed("down") and not is_on_floor():
		attack.scale.x = 1
		attack.rotation_degrees = 90
		attack.position = Vector2(0,25)
	elif Input.is_action_pressed("jump") and not is_on_floor():
		attack.scale.x = 1
		attack.rotation_degrees = -90
		attack.position = Vector2(0,-25)
	else:
		attack.rotation_degrees = 0
		attack.position = Vector2(25 * facing_direction,0)
		
	if Input.is_action_just_pressed("Attack"):
		#PLAY THE ANIM
		attack_hitbox.enabled = true
		await get_tree().create_timer(0.8).timeout
		attack_hitbox.enabled = false
		
