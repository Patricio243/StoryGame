extends GravityStateBase

# State name: FALL

func on_physics_process(delta):
	player.sprite.play(ANIMATION.FALL)
	player.velocity.x = Input.get_axis("ui_left","ui_right") * player.walk_speed
	player.flipnode.update_facing_direction()
	
	handle_gravity(delta)
	player.move_and_slide()

	# Aterrizaje: pasa por LAND (luego LAND decide IDLE/WALK)
	if player.is_on_floor():
		state_machine.change_to(STATE.LAND)
