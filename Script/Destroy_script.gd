class_name _Destroy_script
extends Node


@export var actor : Node2D
@export var _stats_script :  _Stats_Script
@export var  _destroy_effect_spawner : _Spawner

func _ready() -> void:
	_stats_script.no_health.connect(destroy)

func destroy() -> void:
	_destroy_effect_spawner.spawn(actor.global_position)
	actor.queue_free()
