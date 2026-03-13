extends GravityStateBase

# State name: IDLE

func on_physics_process(delta):
	player.sprite.play(ANIMATION.IDLE)
	player.velocity.x = 0
	
	handle_gravity(delta)
	player.move_and_slide()

func on_input(_event):
	if Input.get_axis("ui_left","ui_right") and not GameManager.is_dialogue_active:
		state_machine.change_to(STATE.WALK)
	if Input.is_action_just_pressed("ui_up") and player.is_on_floor() and not GameManager.is_dialogue_active:
		state_machine.change_to(STATE.JUMP)
