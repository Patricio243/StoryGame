class_name ItemInteraction
extends AnimatedSprite2D

@export_enum(Items.BALLGAG,Items.BLINDFOLD,Items.ROPE,Items.VIBRATOR) var item_name:String

@onready var area: Area2D = $Area2D
@onready var collision: CollisionShape2D = $Area2D/CollisionShape2D

var is_player_close:bool = false
var player:Player

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		is_player_close = true
		player = body

func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("Player"):
		is_player_close = false

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_e") and is_player_close:
		player.items.add_item(item_name)
		self.queue_free()
