extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_pressed("accelerate"):
		$LeftWheel.add_constant_torque(500)
		$RightWheel.add_constant_torque(500)
	elif Input.is_action_pressed("decelerate"):
		$LeftWheel.add_constant_torque(-500)
		$RightWheel.add_constant_torque(-500)
	elif Input.is_action_pressed("left"):
		$CarBody.add_constant_torque(-1000)
	elif Input.is_action_pressed("right"):
		$CarBody.add_constant_torque(1000)
	else:
		$LeftWheel.constant_torque = 0
		$RightWheel.constant_torque = 0
		$CarBody.constant_torque = 0
