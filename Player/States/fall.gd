extends State

@export
var move_state: State
@export
var jump_state: State
@export
var idle_state: State

func process_physics(delta: float):
	parent.velocity.y += Gravity * delta
	
	var movement = Input.get_axis("move_left", "move_right") * move_speed
	
	if parent.velocity.x != 0:
		parent.animation.flip_h = movement < 0
	parent.velocity.x = movement * delta
	parent.move_and_slide()
	
	if parent.is_on_floor():
		if movement != 0:
			return move_state
		return idle_state
	
	return null
