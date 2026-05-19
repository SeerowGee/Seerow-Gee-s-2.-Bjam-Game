class_name Player extends CharacterBody2D

@onready var animation: AnimatedSprite2D = $Animation
@onready var state_machine: Node = $StateMachine

func _unhandled_input(event: InputEvent) -> void:
	pass

func _physics_process(delta: float) -> void:
	state_machine.process_physics(delta)
