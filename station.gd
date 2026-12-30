@icon ("res://addons/at-icons/node2d/sign_post.svg")
@tool
class_name Station
extends Node2D

@export var is_express: bool = false
@export var is_important:bool = false

@onready var sprite_2d: Sprite2D = $Sprite2D

func _ready() -> void:
	var label: Label = $Label
	label.text = name

func set_icon(sprite: Texture2D):
	sprite_2d.texture = sprite
