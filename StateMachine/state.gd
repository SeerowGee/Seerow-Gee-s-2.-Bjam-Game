class_name State
extends Node

@export
var animation_name: String

@export
var move_speed: float = 15000

var Gravity: int = ProjectSettings.get_setting("physics/2d/default_gravity")

var parent: Player

func enter():
	parent.animation.play(animation_name)

func exit():
	pass

func process_input(event: InputEvent):
	return null

func process_frame(delta: float):
	return null

func process_physics(delta: float):
	return null
