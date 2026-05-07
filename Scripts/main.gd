extends Node2D

var lightCount = 10
var radius = 200

var trafficScene = preload("res://scenes/traffic_light.tscn")

@onready var Glabel =$GreenLabel
@onready var ALabel =$AmberLabel
@onready var RLabel = $RedLabel

var lights = []

func _ready():
	createLight()
	
	updateLabel()
	
# Called when the node enters the scene tree for the first time.
func createLight():
	for i in range(lightCount):
		
		var light = trafficScene.instantiate()
		var angle = (TAU / lightCount) * i
		
		light.position = Vector2(
			cos(angle),
			sin(angle)
			) * radius
		
		light.state_changed.connect(updateLabel)
		add_child(light)
		
		lights.append(light)
		


func updateLabel():
	var greenCount = 0
	var AmberCount = 0
	var RedCount = 0
	
	for light in lights:
		match light.currentState:
			light.lightState.GREEN:
				greenCount += 1
			light.lightState.AMBER:
				greenCount += 1
			light.lightState.RED:
				greenCount += 1
		
		Glabel.text = "Green: %d" % greenCount
		ALabel.text = "Amber: %d" % AmberCount
		RLabel.text = "Red: %d" % RedCount
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	updateLabel()
