extends CharacterBody3D

func _physics_process(delta):
	if not is_on_floor():
		velocity.y += get_gravity().y * delta 
	
	var dir = Input.get_vector("Left", "Right", "Forward","Back")
	
	velocity.x = dir.x * 5
	velocity.z = dir.y * 5
	
	move_and_slide()
