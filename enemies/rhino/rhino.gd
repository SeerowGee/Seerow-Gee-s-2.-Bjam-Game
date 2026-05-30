extends CharacterBody2D

@onready var vision: RayCast2D = $Vision
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

var gravity: float = 1200.0
var speed: float = -300.0
var deceleration: float = 20.0
var accel:float = 200

func _physics_process(delta: float) -> void:
	var colider = vision.get_collider()
	if !is_on_floor():
		velocity.y += gravity
	
	if colider and colider is Player:
		velocity.x = move_toward(velocity.x, speed, accel * delta)
		print("has vision")
		animated_sprite_2d.play("walk")
		
	else:
		move_toward( velocity.x, 0, speed * deceleration)
		animated_sprite_2d.play("idle")
	print(velocity.x)
	move_and_slide()
