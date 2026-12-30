extends ShapeCast2D
var can_dmg: bool = true
@export var dmg_cooldown: float = 2.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(_delta: float) -> void:
	if is_colliding() and can_dmg:
		for i in get_collision_count():
			var collider = get_collider(i)
			if can_dmg and collider != null and collider.has_method("take_damage"):
				collider.take_damage(30)
				can_dmg = false
				cooldown()
				break
			
			
func cooldown() -> void:
	await get_tree().create_timer(2).timeout
	can_dmg = true
