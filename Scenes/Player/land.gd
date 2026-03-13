extends GravityStateBase

# LAND

@export var land_duration: float = 0.1
var land_timer := 0.0

func start():
	player.sprite.play(ANIMATION.LAND)
	player.particles.display_land_particles()
	player.sprite.squash()
	land_timer = land_duration

func on_physics_process(delta):
	handle_gravity(delta)
	player.move_and_slide()

	land_timer -= delta
	if land_timer <= 0.0:
		if Input.get_axis("ui_left","ui_right") and not GameManager.is_dialogue_active:
			state_machine.change_to(STATE.WALK)
		else:
			state_machine.change_to(STATE.IDLE)
