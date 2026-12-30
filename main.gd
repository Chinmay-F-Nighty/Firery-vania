extends Node
@onready var lavabugspawn_points: Node2D = $LavaBugSpawn
@onready var flyingspawn: Node2D = $FlyingMonsterSpawn

#LavaBug stuff
var lava_bugpath: = "res://scene/Lavabug/lava_bug.tscn"
var lava_bug: PackedScene = load(lava_bugpath)

#FlyingMonster stuff
var flying_monsterpath: = "res://scene/FlyingMonster/flying_monster.tscn"
var flyingM: PackedScene = load(flying_monsterpath)


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	lava_bugs()
	flying_monster()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func lava_bugs() -> void:
	for markers in lavabugspawn_points.get_children():
		var lava_bugspawn = lava_bug.instantiate()
		lava_bugspawn.global_position = markers.global_position
		add_child(lava_bugspawn)
		
func flying_monster() -> void:
	for markers in flyingspawn.get_children():
		var flying_bugspawn = flyingM.instantiate()
		flying_bugspawn.global_position = markers.global_position
		add_child(flying_bugspawn)
