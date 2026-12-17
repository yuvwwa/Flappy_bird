extends CanvasLayer

const DIGITS = [
	preload("res://assets/0.png"),
	preload("res://assets/1.png"),
	preload("res://assets/2.png"),
	preload("res://assets/3.png"),
	preload("res://assets/4.png"),
	preload("res://assets/5.png"),
	preload("res://assets/6.png"),
	preload("res://assets/7.png"),
	preload("res://assets/8.png"),
	preload("res://assets/9.png")
]

@onready var digit1: Sprite2D = $Digit1
@onready var digit2: Sprite2D = $Digit2
@onready var digit3: Sprite2D = $Digit3

var score = 0

func _ready() -> void:
	update_score()

func add_point() -> void:
	score += 1
	update_score()

func update_score() -> void:
	var hundreds = (score / 100) % 10
	var tens = (score / 10) % 10
	var units = score % 10

	digit1.texture = DIGITS[hundreds]
	digit2.texture = DIGITS[tens]
	digit3.texture = DIGITS[units]
