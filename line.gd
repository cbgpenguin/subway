@icon ("res://addons/at-icons/node2d/line_graph.svg")
class_name Line
extends Node

@export var headway: int = 100
@export var express_headway: int = 100
@export var color: Color = Color()
@export var station_sprite: Sprite2D
@export var express_station_sprite: Sprite2D

var stations: Array[Station]
var express_stations: Array[Station]

var path: Path2D

var trains: Array[Train] = [] 
var express_trains: Array[Train] = [] 

const TRAIN_SCENE = preload("res://train.tscn")
const EXPRESS_TRAIN_SCENE = preload("res://express_train.tscn")


@onready var train_timer: Timer = $TrainTimer
@onready var express_train_timer: Timer = $ExpressTrainTimer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	assert(get_node_or_null("Path2D") != null, "Missing required Path2D child!")
	path = get_node("Path2D")
	
	assert(get_node_or_null("Stations") != null, "Missing Stations folder named Stations")
	var stationsFolder = get_node("Stations")

	assert(stationsFolder.get_child_count() >= 2, "Not enough stations for two terminals")
	for child in stationsFolder.get_children():
		var station := child as Station
		assert(station != null, "Either I messed up or you (still me) put somthing that isn't a station in the stations folder" + " | Child: " + child.name)
		stations.append(station)
		if station.is_express:
			express_stations.append(station)
	
	
	train_timer.wait_time = headway / Globals.timeScale


func _on_train_timer_timeout() -> void:
	path.add_child(TRAIN_SCENE.instantiate())
	train_timer.start()


func _on_express_train_timer_timeout() -> void:
	path.add_child(EXPRESS_TRAIN_SCENE.instantiate())
	express_train_timer.start()
