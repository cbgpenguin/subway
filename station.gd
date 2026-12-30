@icon ("res://addons/at-icons/node2d/sign_post.svg")
@tool
class_name Station
extends Node2D

@export var is_express: bool = false
@export var is_important:bool = false

@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var label: Label = $Label

func _process(_delta: float) -> void:
	label.text = name

func set_icon(sprite: Texture2D):
	sprite_2d.texture = sprite
