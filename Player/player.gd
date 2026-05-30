class_name Player extends CharacterBody2D

@onready var animation: AnimatedSprite2D = $Animation

@export var base_speed: float = 400.0
@export var base_acceleration: float = 700.0
@export var base_friction: float = 1300.0
var base_gravity = ProjectSettings.get_setting("physics/2d/default_gravity")
@export var base_jump_force: float = 700.0
@export var run_speed: float = 600

var current_speed = base_speed
var current_accel = base_acceleration
var current_friction = base_friction
var current_jump_force = base_jump_force
var current_gravity = base_gravity

var momentum_gravity_multiplier = 1.5 

var momentum_threshold = 100.0

var air_control: float = 0.3

var walking: bool = false

func _physics_process(delta: float) -> void:
	var horizontal_speed = abs(velocity.x)
	var speed_ratio = clamp((horizontal_speed - momentum_threshold) / (current_speed - momentum_threshold), 0.0, 1.0)
	var direction = Input.get_axis("move_left","move_right")
	var accel = current_accel
	var friction = current_friction
	current_gravity = base_gravity * (1.0 + (speed_ratio * momentum_gravity_multiplier))
	
	if not is_on_floor():
		velocity.y += current_gravity * delta
		friction = 0.0
		velocity.x = direction * base_speed
	
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y -= current_jump_force
	
	if Input.is_action_pressed("run"):
		current_speed = run_speed
	
	if direction != 0:
		velocity.x = move_toward(velocity.x, direction * current_speed, accel * delta)
		walking = true
	else:
		velocity.x = move_toward(velocity.x, 0, friction * delta)
	
	if velocity.y < 0:
		animation.play("jump")
		walking = false
	elif velocity.y > 0:
		animation.play("fall")
		walking = false
	elif walking == true:
		animation.play("walk")
	if velocity == Vector2(0,0):
		animation.play("idle")
	if velocity.x < 0:
		animation.flip_h = true
	if velocity.x > 0:
		animation.flip_h = false
	
	move_and_slide()

func die():
	queue_free()
	Signals.player_died.emit()
