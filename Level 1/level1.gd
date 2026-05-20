extends Node2D

const PLAYER = preload("res://Player/player.tscn")

@onready var player_spawn_point: Marker2D = $PlayerSpawnPoint


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Signals.player_died.connect(spawn_player)
	spawn_player()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func spawn_player():
	var player = PLAYER.instantiate()
	player.global_position = player_spawn_point.global_position
	add_child(player)

func _on_killzone_body_entered(body: Node2D) -> void:
	if body.has_method("die"):
		body.die()
