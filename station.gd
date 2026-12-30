@icon ("res://addons/at-icons/node2d/sign_post.svg")
class_name Station
extends Node

@export var is_express: bool = false
@export var is_important:bool = false

@onready var sprite_2d: Sprite2D = $Sprite2D

func set_icon(sprite: Sprite2D):
	sprite_2d.texture = sprite.texture
