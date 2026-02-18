class_name _Move
extends Node

@export var actor : Node2D
@export var speed : Vector2 

func  _process(delta: float) -> void:
	actor.translate(speed * delta)
