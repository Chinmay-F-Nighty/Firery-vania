extends Node
@onready var spawn_points: Node2D = $Markernodes

var lava_bugpath: = "res://scene/Lavabug/lava_bug.tscn"
var lava_bug: PackedScene = load(lava_bugpath)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	lava_bugs()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func lava_bugs() -> void:
	for markers in spawn_points.get_children():
		var lava_bugspawn = lava_bug.instantiate()
		lava_bugspawn.global_position = markers.global_position
		add_child(lava_bugspawn)
