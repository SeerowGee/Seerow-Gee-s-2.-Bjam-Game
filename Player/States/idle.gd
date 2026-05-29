extends State

@export
var move_state: State
@export
var jump_state: State
@export
var fall_state: State

@export_range(0,1)
var deceleration: float = 0.1

func enter():
	super()
	#parent.velocity.x = 0
	print(parent.velocity.x)

func process_input(event: InputEvent):
	move_toward(
	parent.velocity.x, 0, move_speed * deceleration
	)
	if Input.is_action_just_pressed("jump") and parent.is_on_floor():
		return jump_state
	if Input.is_action_pressed("move_left") or Input.is_action_pressed("move_right") :
		return move_state
	return null

func process_physics(delta: float):
	parent.velocity.y = Gravity * delta
	
	if !parent.is_on_floor():
		return fall_state
	
	return null
