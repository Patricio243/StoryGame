extends GravityStateBase

# State name: JUMP

@export var apex_eps: float = 0.0  # usa 0 o un pequeño margen si lo necesitas

func start():
	player.velocity.y = player.jump_speed
	player.sprite.stretch()

func on_physics_process(delta):
	
	player.sprite.play(ANIMATION.JUMP)
	# Horizontal
	player.velocity.x = Input.get_axis("ui_left","ui_right") * player.walk_speed
	player.flipnode.update_facing_direction()
	
	# Física
	handle_gravity(delta)
	player.move_and_slide()

	# ---- TRANSICIONES DE FÍSICA (SIEMPRE DESPUÉS DE move_and_slide) ----
	if player.is_on_floor() and player.velocity.y >= 0.0:
		state_machine.change_to(STATE.LAND)
		return

	# Pasar a caída cuando dejas de subir
	if not player.is_on_floor() and player.velocity.y > apex_eps:
		state_machine.change_to(STATE.FALL)
