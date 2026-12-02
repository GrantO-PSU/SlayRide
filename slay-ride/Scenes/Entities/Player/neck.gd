extends Node3D

var sense = 0.005
func _ready():
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		$"..".rotation.y -= event.screen_relative.x * sense
		self.rotation.x -= event.screen_relative.y * sense
		self.rotation_degrees.x = clampf(self.rotation_degrees.x, -80, 80)
