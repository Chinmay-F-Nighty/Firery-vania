extends CharacterBody2D
var spawn_position: Vector2

@onready var attack_hitbox: ShapeCast2D = $Attack/AttackHitbox
@onready var attack: Node2D = $Attack
@onready var anim: AnimatedSprite2D = $AnimatedSprite2D


var knockback: Vector2 = Vector2.ZERO
var can_knockback: bool = true

const SPEED = 150.0
const JUMP_VELOCITY = -300.0
var facing_direction = 1


const wall_pushback = 150
var wall_jump_amount = 3
var wall_slide_speed = 50

var is_dead = false
var is_attacking = false
var hp: int = 90

func _ready() -> void:
	spawn_position= global_position + Vector2(50,0)

func Knockbackable(push_direction: Vector2, force: float) -> void:
	if can_knockback:
		if is_attacking and attack.rotation_degrees == 90:
			velocity.y= -force	
	else:
		velocity.x = sign(push_direction.x) * force


func take_damage(amount: int) -> void:
	if is_dead:
		return
	hp -= amount
	flash_red()
	
	if hp <= 0:
		is_dead = true
		#Play Dmg ANim
		tempDeath()
		await get_tree().create_timer(3).timeout
		respawn()

func flash_red() -> void:
	$AnimatedSprite2D.modulate = Color.RED
	await get_tree().create_timer(0.2).timeout
	$AnimatedSprite2D.modulate = Color.WHITE
func tempDeath() -> void:
	hide()
	$CollisionShape2D.set_deferred("disabled",true)
	
func respawn() -> void:
	global_position = spawn_position
	velocity = Vector2.ZERO
	show()
	$CollisionShape2D.set_deferred("disabled",false)
	hp = 90
	is_dead = false
	is_attacking = false
	

func _physics_process(delta: float) -> void:
	if is_dead:
		return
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
	
	if is_on_floor() and anim.flip_v:
		anim.flip_v = false
		is_attacking = false
	
	update_anim(direction)

func Attack() -> void:
	attack.scale.x = facing_direction 
	
	if is_attacking:
		return
		
	if Input.is_action_pressed("down") and not is_on_floor():
		attack.scale.x = 1
		attack.rotation_degrees = 90
		attack.position = Vector2(0,25)
	elif Input.is_action_pressed("jump") and not is_on_floor():
		pass
	elif Input.is_action_pressed("Up"):
		attack.scale.x = 1
		attack.rotation_degrees = -90
		attack.position = Vector2(0,-25)
	else:
		attack.rotation_degrees = 0
		attack.position = Vector2(25 * facing_direction,0)
		
	if Input.is_action_just_pressed("Attack") and not is_attacking:
		is_attacking = true
		if attack.rotation_degrees == -90:
			anim.play("UpAttack")
		elif attack.rotation_degrees == 90:
			anim.flip_v = true
			anim.play("UpAttack")
		else:
			anim.flip_v = false
			anim.play("AttackAnim.")
		attack_hitbox.trigger = true
		attack_hitbox.enabled = true
		await get_tree().create_timer(0.35).timeout
		attack_hitbox.enabled = false
		anim.flip_v = false
		is_attacking = false
		
func update_anim(direction: float) -> void:
	anim.flip_h = (facing_direction < 0)
	
	if is_attacking:
		return
	else:
		anim.flip_v = false
		if direction != 0:
			anim.play("Default")
