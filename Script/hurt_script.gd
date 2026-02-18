class_name _Hurt_Script

extends Node


@export var hurtbox_script : _Hurtbox_Sript
@export var stats_script : _Stats_Script


func _ready() -> void:
	hurtbox_script.hurt.connect(func(hitbox_script : _Hitbox_Script):
		stats_script.health -= hitbox_script.dmg
		)
