extends Node2D

const LIGHT_COUNT := 10
const RADIUS := 250.0

var trafficScene = preload("res://scenes/traffic_light.tscn")

var lights = []

@onready var greenLabel = $GreenLabel
@onready var amberLabel = $AmberLabel
@onready var redLabel = $RedLabel


func _ready():

	randomize()

	createLights()

	await get_tree().process_frame

	updateLabel()


func createLights():

	for i in range(LIGHT_COUNT):

		var light = trafficScene.instantiate()

		var angle = (TAU / LIGHT_COUNT) * i

		light.position = Vector2(
			cos(angle),
			sin(angle)
		) * RADIUS

		light.state_changed.connect(updateLabel)

		add_child(light)

		lights.append(light)


func updateLabel():

	var greenCount := 0
	var amberCount := 0
	var redCount := 0

	for light in lights:

		match light.currentState:

			0:
				greenCount += 1

			1:
				amberCount += 1

			2:
				redCount += 1

	greenLabel.text = "Green: %d" % greenCount
	amberLabel.text = "Amber: %d" % amberCount
	redLabel.text = "Red: %d" % redCount
