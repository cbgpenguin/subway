@icon ("res://addons/at-icons/node2d/train.svg")
class_name Train
extends PathFollow2D

var people: int = 0
const MAX_SPEED = 50 #px/s
const ACELERATION = 1/4.0 #if you are this many px away you go the number of pixles away from the next station that you are per second
#if that's 4.0 than speed 10 will be achived at 40px and a speed of 50px/s at 200
var MIN_SPEED = 7
var speed

func _process(delta: float) -> void:
	speed = minf(MAX_SPEED, maxf(get_curve_distance_to_nearest_control_point() * ACELERATION, MIN_SPEED))
	progress += speed* Globals.timeScale * delta
	
	

func get_curve_distance_to_nearest_control_point() -> float: #didn't write this code!
	var path := get_parent() as Path2D

	var curve := path.curve
	var best_delta := INF

	for i in curve.point_count:
		var pt_offset := curve.get_closest_offset(curve.get_point_position(i))
		var delta := absf(progress - pt_offset)
		if loop and curve.get_baked_length() > 0.0:
			delta = minf(delta, curve.get_baked_length() - delta)
		best_delta = minf(best_delta, delta)

	return best_delta
