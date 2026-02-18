extends Node2D

@onready var _hurtbox_sript: _Hurtbox_Sript = $_Hurtbox_Sript
@onready var _stats_script: _Stats_Script = $_Stats_Script
@onready var _shake_script: _Shake_Script = $_Shake_Script
@onready var _hitbox_script: _Hitbox_Script = $_Hitbox_Script
@onready var _destroy_script: _Destroy_script = $_Destroy_script


func _ready() -> void:
	
	_hurtbox_sript.hurt.connect(func(hitbox : _Hitbox_Script):
		_shake_script.on_shake())
		
	_stats_script.no_health.connect(queue_free)
	_hitbox_script.hit_hurtbox.connect(_destroy_script.destroy.unbind(1))
