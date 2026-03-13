extends GravityStateBase

#enum IdleType { FREE, HANDS, LEGS, HANDS_LEGS }
enum IdleType { FREE, TIED, GAG, VIDE, BLIND}
var idle_type: IdleType

func start():
	idle_type = _determine_idle_type()
	_play_idle_animation(idle_type)

func _determine_idle_type() -> IdleType:
	if player.is_tied:
		return IdleType.TIED
	else:
		return IdleType.FREE
	#if player.is_free_hands and player.is_free_legs:
		#return IdleType.FREE
	#elif not player.is_free_hands and player.is_free_legs:
		#return IdleType.HANDS
	#elif player.is_free_hands and not player.is_free_legs:
		#return IdleType.LEGS
	#else:
		#return IdleType.HANDS_LEGS

func _play_idle_animation(type: IdleType):
	match type:
		IdleType.FREE:
			player.sprite.play(ANIMATION.IDLE)
		IdleType.TIED:
			player.sprite.play(ANIMATION.TIED)
		#IdleType.HANDS:
			#player.sprite.play("idle_hands")
		#IdleType.LEGS:
			#player.sprite.play("idle_legs")
		#IdleType.HANDS_LEGS:
			#player.sprite.play("idle_handslegs")

func on_physics_process(delta):
	player.velocity.x = 0
	handle_gravity(delta)
	player.move_and_slide()

func on_input(_event):
	if Input.get_axis("ui_left", "ui_right") and not player.is_tied:
		state_machine.change_to(STATE.WALK)
	elif Input.is_action_just_pressed("ui_up") and player.is_on_floor() and not player.is_tied:
		state_machine.change_to(STATE.JUMP)
	if Input.is_action_just_pressed("ui_e") and player.is_tied:
		state_machine.change_to(STATE.STRUGGLE)
