extends Node2D

signal state_changed

enum LightState {
	GREEN,
	AMBER,
	RED
}

var currentState : LightState

var radius := 20.0

@onready var timer = $Timer


func _ready():

	# Random starting state
	currentState = randi() % 3

	queue_redraw()

	state_changed.emit()

	start_random_timer()


func start_random_timer():

	timer.wait_time = randf_range(0.5, 3.0)

	timer.start()


func _on_timer_timeout():

	next_state()

	start_random_timer()


func next_state():

	match currentState:

		LightState.GREEN:
			currentState = LightState.AMBER

		LightState.AMBER:
			currentState = LightState.RED

		LightState.RED:
			currentState = LightState.GREEN

	queue_redraw()

	state_changed.emit()


func _draw():

	var color : Color

	match currentState:

		LightState.GREEN:
			color = Color.GREEN

		LightState.AMBER:
			color = Color(1.0, 0.7, 0.0)

		LightState.RED:
			color = Color.RED

	draw_circle(Vector2.ZERO, radius, color)
