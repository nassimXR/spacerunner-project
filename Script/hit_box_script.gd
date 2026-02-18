class_name _Hitbox_Script
extends Area2D

@export var dmg =  1.0

signal hit_hurtbox(hurtbox)

func _ready() :
	area_entered.connect(_when_hurtbox_entered)

func _when_hurtbox_entered(hurtbox  : _Hurtbox_Sript):
	if not  hurtbox is _Hurtbox_Sript : return
	if hurtbox.is_invincible : return
	hit_hurtbox.emit(hurtbox)
	hurtbox.hurt.emit(self)
