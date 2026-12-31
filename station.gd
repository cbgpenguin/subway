@icon ("res://addons/at-icons/node2d/sign_post.svg")
@tool
class_name Station
extends Node2D

@export var is_express: bool = false
@export var is_important:bool = false
@export var show_lable: = true

@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var label: Label = $Label

func _ready() -> void:
	if !show_lable:
		label.queue_free()

func _process(_delta: float) -> void:
	if show_lable:
		label.text = name

func set_icon(sprite: Texture2D):
	sprite_2d.texture = sprite
