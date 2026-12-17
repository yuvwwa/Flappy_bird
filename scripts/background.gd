extends Node2D

@export var scroll_speed: float = 150.0

@onready var background_1: Sprite2D = $Background1
@onready var background_2: Sprite2D = $Background2

const SCREEN_WIDTH = 912.0
const BACKGROUND_WIDTH = 912.0


func _process(delta: float) -> void:
	background_1.position.x -= scroll_speed * delta
	background_2.position.x -= scroll_speed * delta

	# перемещаем фон, который полностью ушел за экран
	if background_1.position.x <= -BACKGROUND_WIDTH / 2:
		background_1.position.x = background_2.position.x + BACKGROUND_WIDTH

	if background_2.position.x <= -BACKGROUND_WIDTH / 2:
		background_2.position.x = background_1.position.x + BACKGROUND_WIDTH
