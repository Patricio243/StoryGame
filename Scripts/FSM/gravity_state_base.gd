class_name GravityStateBase
extends StateBase

var player:Player:
	set(value):
		controlled_node = value
	get:
		return controlled_node

var gravity:float = ProjectSettings.get_setting("physics/2d/default_gravity")

func handle_gravity(delta:float):
	player.velocity.y += gravity * delta
