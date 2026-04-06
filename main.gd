extends Node2D

var debug_origin: Vector2
var debug_force: Vector2
var debug_dir: Vector2
var dbg_body_pos: Vector2
var dbg_planet_pos: Vector2
var dbg_dir: Vector2


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


func _physics_process(delta: float) -> void:
	var planet_pos = %Planet.global_position
	var body = %Car/CarBody
	var body_pos = body.global_position
	
	var direction = planet_pos - body_pos
	var distance = max(20, direction.length())
	
	if distance == 0:
		return
	
	var force_dir = direction.normalized()
	var strength = 10000000000.0
	
	var force = force_dir * (strength / (distance * distance))

	body.apply_central_force(force)
	%Car/LeftWheel.apply_central_force(force)
	%Car/RightWheel.apply_central_force(force)

	# store EVERYTHING
	dbg_body_pos = body_pos
	dbg_planet_pos = planet_pos
	dbg_dir = force_dir

	queue_redraw()

func _draw() -> void:
	if dbg_dir == Vector2.ZERO:
		return

	var local_start = to_local(dbg_body_pos)
	var local_end = to_local(dbg_body_pos + dbg_dir * 150.0)
	draw_line(local_start, local_end, Color.GREEN, 3)
