extends GravityStateBase

# State name: WALK

func on_physics_process(delta):
	player.sprite.play(ANIMATION.WALK)
	player.velocity.x = Input.get_axis("ui_left","ui_right") * player.walk_speed
	player.flipnode.update_facing_direction()
	
	handle_gravity(delta)
	player.move_and_slide()

	if not player.is_on_floor():
		state_machine.change_to(STATE.FALL)
	elif Input.get_axis("ui_left","ui_right") == 0.0:
		state_machine.change_to(STATE.IDLE)

func on_input(_event):
	if Input.is_action_just_pressed("ui_up") and player.is_on_floor():
		state_machine.change_to(STATE.JUMP)
