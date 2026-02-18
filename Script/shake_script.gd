class_name _Shake_Script
extends Node


@export var node :  Node2D
@export var shake_time : =  0.6
@export var shake_value : =  3.0

var original_pos : Vector2
var shake = 0.0

func _ready():
	original_pos =  node.global_position

func on_shake():
	shake  = shake_value
	var tween = create_tween()
	tween.tween_property(self,"shake",0.0,shake_time).from_current()

func _physics_process(delta: float):
	if shake > 0 :
		node.global_position = original_pos  + Vector2(randf_range(-shake,shake),randf_range(-shake,shake))
	else :
		node.global_position = original_pos
