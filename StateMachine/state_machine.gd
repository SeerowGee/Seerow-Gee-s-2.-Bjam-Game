extends Node

var current_state: State

func init(parent: Player):
	for child in get_children():
		child.parent = parent

func process_input(event: InputEvent):
	pass

func process_frame(delta: float):
	pass

func process_physics(delta: float):
	pass
