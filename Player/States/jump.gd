extends State

@export
var move_state: State
@export
var idle_state: State
@export
var fall_state: State

@export
var jump_force: int = 900

func enter():
	parent.velocity.y = -jump_force

func process_frame(delta: float):
	parent.velocity.y += Gravity * delta
	
	var movement = Input.get_axis("move_left", "move_right") * move_speed 
	
	if parent.velocity.y > 0:
		return fall_state
	
	if parent.velocity.x != 0:
		parent.animation.flip_h = movement < 0
	parent.velocity.x = movement * 2 * delta
	parent.move_and_slide()
	
	if parent.is_on_floor():
		if movement != 0:
			return move_state
		return idle_state
	
	return null
