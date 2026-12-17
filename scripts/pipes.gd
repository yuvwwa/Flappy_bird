extends Node2D

const PIPE_PAIR_SCENE = preload("res://scenes/PipePair.tscn")

const SPAWN_INTERVAL = 2.2
const SPAWN_POSITION_X = 1000.0

var spawn_timer = 0.0

func _process(delta: float) -> void:
	spawn_timer += delta

	if spawn_timer >= SPAWN_INTERVAL:
		spawn_timer = 0.0
		spawn_pipe_pair()

func spawn_pipe_pair() -> void:
	var pipe_pair = PIPE_PAIR_SCENE.instantiate()

	add_child(pipe_pair)

	pipe_pair.position = Vector2(
		SPAWN_POSITION_X,
		0
	)
