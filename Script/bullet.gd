extends Node2D
@onready var vosn2: VisibleOnScreenNotifier2D = $VisibleOnScreenNotifier2D
@onready var _hitbox_script: _Hitbox_Script = $_Hitbox_Script

func _ready() -> void:
	vosn2.screen_exited.connect(queue_free)
	_hitbox_script.hit_hurtbox.connect(queue_free.unbind(1))
