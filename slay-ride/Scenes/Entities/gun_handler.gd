extends Node3D

var ammoLeft = maxAmmo
@export var maxAmmo := 6
@export var shotCD = 1
var bPreload = preload("res://Scenes/Entities/Bullet/bullet.tscn")
var b
func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("Shoot"):
		attemptShoot()
func attemptShoot():
	shoot()
func shoot():
	b  = bPreload.instantiate()
	get_tree().current_scene.add_child(b)
	b.global_position = $ShootMarker.global_position
	b.rotation = $"../../..".rotation
