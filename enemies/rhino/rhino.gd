extends CharacterBody2D

@onready var vision: RayCast2D = $Vision

const JUMP_VELOCITY = -400.0

var gravity: float = 1200.0
var speed = 300.0

func _physics_process(delta: float) -> void:
	
	if !is_on_floor():
		velocity.y += gravity
	
	if vision.collide_with_bodies:
		velocity.x += speed
		print("has vision")
