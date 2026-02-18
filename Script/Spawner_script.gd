class_name _Spawner
extends Node2D


@export var scene : PackedScene

func spawn(spawn_position :  Vector2 = Vector2.ZERO, parent : Node = null) :
	assert(scene is PackedScene, "Error")
	var instance = scene.instantiate()
	
	# Handle parent assignment
	if parent == null:
		parent = get_tree().current_scene
	parent.add_child(instance)
	
	# Handle position
	if spawn_position == Vector2.ZERO:
		instance.global_position = global_position
	else:
		instance.global_position = spawn_position
	
	return instance
