@icon ("res://addons/at-icons/node2d/train.svg")
class_name Train
extends PathFollow2D

var people: int = 0
const MAX_SPEED = 50 #px/s
const ACELERATION = 1/4.0 #if you are this many px away you go the number of pixles away from the next station that you are per second
#if that's 4.0 than speed 10 will be achived at 40px and a speed of 50px/s at 200
var MIN_SPEED = 7
var speed
var isForward: bool = true
@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var timer: Timer = $Timer
var moving = true

func _ready() -> void:
	timer.start(20 / Globals.time_scale)
	if !isForward:
		progress_ratio = 1
		sprite_2d.rotation_degrees += 180

func _process(delta: float) -> void:
	if timer.is_stopped():
		speed = minf(MAX_SPEED, maxf(get_curve_distance_to_nearest_station_and_terminate() * ACELERATION, MIN_SPEED))
		if isForward:
			progress += speed* Globals.time_scale * delta
		else:
			progress -= speed* Globals.time_scale * delta
	
	

func get_curve_distance_to_nearest_station_and_terminate() -> float: #didn't write some of this code!
	var path := get_parent() as Path2D
	var curve := path.curve
	var best_delta := INF
	
	for i in curve.point_count:
		if name == "ExpressTrain":
			if !(get_parent().get_parent().get_node("Stations").get_child(i) as Station).is_express:
				continue
		var pt_offset := curve.get_closest_offset(curve.get_point_position(i))
		var delta := absf(progress - pt_offset)
		if delta < 1.1 and moving:
			timer.start()
			moving = false
		else: 
			moving = true
		if i == 0 and !isForward and delta < 1.1:
			queue_free()
		if i == get_parent().get_parent().get_node("Stations").get_child_count()-1 and isForward and delta < 1.1:
			queue_free()
		if loop and curve.get_baked_length() > 0.0:
			delta = minf(delta, curve.get_baked_length() - delta)
		best_delta = minf(best_delta, delta)
		if best_delta == delta:
			print(get_parent().get_parent().name + (get_parent().get_parent().get_node("Stations").get_child(i) as Station).name)

	return best_delta
