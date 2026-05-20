class_name Player extends CharacterBody2D

@onready var animation: AnimatedSprite2D = $Animation
@onready var state_machine: Node = $StateMachine

func  _ready() -> void:
	state_machine.init(self)

func _unhandled_input(event: InputEvent) -> void:
	state_machine.process_input(event)

func _physics_process(delta: float) -> void:
	state_machine.process_physics(delta)

func _process(delta: float) -> void:
	state_machine.process_frame(delta)

func die():
	queue_free()
	Signals.player_died.emit()
