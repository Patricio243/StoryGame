class_name DialogInteraction
extends Area2D

@export var MY_DIALOG:DialogueResource
@export var shape_resource:Shape2D

var is_player_close:bool = false

func _ready() -> void:
	$CollisionShape2D.shape = shape_resource if shape_resource else RectangleShape2D.new()
	DialogueManager.dialogue_started.connect(_on_dialogue_started)
	DialogueManager.dialogue_ended.connect(_on_dialogue_ended)

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		is_player_close = true

func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("Player"):
		is_player_close = false

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_e") and is_player_close and not GameManager.is_dialogue_active:
		DialogueManager.show_dialogue_balloon(MY_DIALOG,"start")

func _on_dialogue_started(_dialogue):
	GameManager.is_dialogue_active = true

func _on_dialogue_ended(_dialogue):
	GameManager.is_dialogue_active = false
