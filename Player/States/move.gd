extends State

@export
var idle_state: State
@export
var jump_state: State
@export
var fall_state: State

@export_range(0,1)
var acceleration: float = 0.09

@export_range(0,1)
var deceleration: float = 0.1

func process_input(event: InputEvent):
	if Input.is_action_just_pressed("jump") and parent.is_on_floor():
		return jump_state

func process_frame(delta: float):
	return null

func process_physics(delta: float):
	parent.velocity.y += Gravity * delta
	var movement = Input.get_axis("move_left","move_right") 
	if Input.is_action_pressed("run"):
		speed = run_speed
	else:
		speed = move_speed
	
	parent.velocity.x = move_toward(
	parent.velocity.x, movement * speed, speed * acceleration
	)
	
	if movement == 0:
		return idle_state
	
	parent.animation.flip_h = movement < 0
	 
	parent.move_and_slide()
	
	if !parent.is_on_floor():
		return fall_state
