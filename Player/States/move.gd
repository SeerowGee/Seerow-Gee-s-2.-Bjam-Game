extends State

@export
var idle_state: State
@export
var jump_state: State
@export
var fall_state: State


func process_input(event: InputEvent):
	if Input.is_action_just_pressed("jump") and parent.is_on_floor():
		return jump_state

func process_frame(delta: float):
	return null

func process_physics(delta: float):
	parent.velocity.y += Gravity * delta
	
	var movement = Input.get_axis("move_left","move_right") * move_speed
	
	if movement == 0:
		return idle_state
	
	parent.animation.flip_h = movement < 0
	parent.velocity.x = movement * delta
	parent.move_and_slide()
	
	if !parent.is_on_floor():
		return fall_state
