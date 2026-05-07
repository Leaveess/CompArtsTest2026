extends Node2D

signal state_changed
enum lightState{
	GREEN,
	AMBER,
	RED
}
var currentState = lightState.GREEN
var radius = 20
@onready var timer = $Timer



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	randomize()
	currentState = randi() % 3
	
	queue_redraw()
	
	startRandomTime()

func startRandomTime():
	timer.wait_time = randf_range(0.5, 3.0)
	timer.start()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_timer_timeout() -> void:
	nextState()
	startRandomTime()

func nextState():
	
	match currentState:
		lightState.GREEN:
			currentState = lightState.AMBER
		lightState.AMBER:
			currentState = lightState.RED
		lightState.RED:
			currentState = lightState.GREEN
	state_changed.emit
	queue_redraw()
	

func _draw():
	var color : Color
	
	match currentState:
		lightState.GREEN: 
			color = Color.GREEN
		lightState.AMBER: 
			color = Color(1.0, 0.7, 0.0)
		lightState.RED: 
			color = Color.RED
	
	draw_circle(Vector2.ZERO, radius, color)
		
