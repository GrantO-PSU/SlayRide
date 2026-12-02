extends CharacterBody3D
var t : Tween
var tTime = 0.1
func _physics_process(delta: float) -> void:
	if self.is_on_floor() == false:
		self.velocity.y = -9.8
	move_and_slide()

func _input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("crouch"):
		t = get_tree().create_tween()
		t.tween_property($CollisionShape3D, "scale", Vector3($CollisionShape3D.scale.x, $CollisionShape3D.scale.y / 4, $CollisionShape3D.scale.z), tTime).set_trans(Tween.TRANS_ELASTIC)
		print("Crouching")
	elif Input.is_action_just_released("crouch"):
		t = get_tree().create_tween()
		t.tween_property($CollisionShape3D, "scale", Vector3($CollisionShape3D.scale.x, 1, $CollisionShape3D.scale.z), tTime)
