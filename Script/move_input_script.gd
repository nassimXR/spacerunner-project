class_name _MoveInput
extends Node

@export var  move_class : _Move
@export var move_var : _MoveVar
func _process(delta: float) -> void:
	var input_axis_x = Input.get_axis("ui_left","ui_right")
	var input_axis_y = Input.get_axis("ui_up","ui_down")
	move_class.speed = Vector2(input_axis_x  *  move_var.speed , input_axis_y * move_var.speed)
