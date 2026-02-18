extends Node2D

@onready var canon: Marker2D = $canon
@onready var _spawner: _Spawner = $_Spawner
@onready var shoot_rate: Timer = $shoot_rate
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var _move: _Move = $_Move
@onready var defult: Node2D = $defult
@onready var right: Node2D = $right
@onready var left: Node2D = $left


func _ready() -> void:
	pass

func _process(delta: float) -> void:
	animate_player()

func _input(event):
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			bullet_sh()
			shoot_rate.timeout.connect(bullet_sh)
			shoot_rate.start()
		else :
			shoot_rate.stop()


func bullet_sh() -> void :
	_spawner.spawn(canon.global_position)

func  animate_player() -> void :
	if _move.speed.x < 0 :
		animated_sprite_2d.play("left")
		defult.visible = false
		right.visible =  false
		left.visible = true
	elif _move.speed.x > 0 :
		animated_sprite_2d.play("right")
		defult.visible = false
		right.visible =  true
		left.visible = false
	else :
		animated_sprite_2d.play("default")
		defult.visible = true
		right.visible =  false
		left.visible = false
		
		
