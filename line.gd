@icon ("res://addons/at-icons/node2d/line_graph.svg")
@tool
class_name Line
extends Node

@export var headway: int = 100
@export var express_headway: int = 0
@export var color: Color = Color()
@export var station_sprite: Texture2D
@export var express_station_sprite: Texture2D
#@export var through_run: Array[ThroughRun] = []

var stations: Array[Station]
var express_stations: Array[Station]


const TRAIN_SCENE = preload("res://train.tscn")
const EXPRESS_TRAIN_SCENE = preload("res://express_train.tscn")


@onready var train_timer: Timer = $TrainTimer
@onready var express_train_timer: Timer = $ExpressTrainTimer

@onready var path: Path2D = $Path2D
@onready var line_2d: Line2D = $Path2D/Line2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	train_timer.wait_time = headway / Globals.timeScale

func _process(_delta: float) -> void:
	path.curve.clear_points()
	line_2d.clear_points()
	
	assert(path != null, "gotta get that path2D")
	
	assert(get_node_or_null("Stations") != null, "Missing Stations folder named Stations")
	var stationsFolder = get_node("Stations")

	assert(stationsFolder.get_child_count() >= 2, "Not enough stations for two terminals")
	for child in stationsFolder.get_children():
		var station := child as Station
		assert(station != null, "Either I messed up or you (still me) put somthing that isn't a station in the stations folder" + " | Child: " + child.name)
		stations.append(station)
		path.curve.add_point(station.position)
		if station.is_express:
			express_stations.append(station)
	if express_headway > 0:
		assert(express_stations.size() >= 2, "express timer isn't 0 but there arn't enough express stations for two terminals")
		
	
	line_2d.default_color = color
	line_2d.points = path.curve.get_baked_points()


func _on_train_timer_timeout() -> void:
	path.add_child(TRAIN_SCENE.instantiate())
	train_timer.start()


func _on_express_train_timer_timeout() -> void:
	path.add_child(EXPRESS_TRAIN_SCENE.instantiate())
	express_train_timer.start()
