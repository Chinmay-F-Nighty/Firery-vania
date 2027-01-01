extends ShapeCast2D
var attackdmg: bool = true
@export var dmg_cooldown: float = 1.0

@export var knockback: float = 300
@export var Knockcooldown: float = 0.5

var trigger: bool = true


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(_delta: float) -> void:
	if is_colliding() and attackdmg:
		for i in get_collision_count():
			var collider = get_collider(i)
			if attackdmg and collider != null and collider.has_method("take_damageEnemey"):
				collider.take_damageEnemey(10)
				attackdmg = false 
				cooldown()
				break
	if is_colliding() and trigger:
		var push_direction = get_collision_normal(0)
		var parent = get_parent().get_parent()
		if parent and parent.has_method("Knockbackable"):
			parent.Knockbackable(push_direction,knockback)
			kcooldown()
			
func kcooldown() -> void:
	trigger = false
	await get_tree().create_timer(Knockcooldown).timeout
	trigger = true
		
				
func cooldown() -> void:
	await get_tree().create_timer(dmg_cooldown).timeout
	attackdmg = true
	
