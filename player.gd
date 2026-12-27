extends CharacterBody2D

const SPEED = 150.0
const JUMP_VELOCITY = -300.0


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
		velocity.x = move_toward(velocity.x,direction * SPEED,20.0)
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
