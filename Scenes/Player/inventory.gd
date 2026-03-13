class_name Inventory
extends Node2D

@onready var player: Player = $".."

# key value
var inventario:Dictionary = {}

func add_item(item_name:String,among:int = 1):
	#if inventario.has(item_name):
		#inventario[item_name] -= among
	#else:
		#inventario[item_name] = among
	_change_item_num(item_name,among)
	equip_item(item_name)
	_print_items()

func delete_item(item_name:String,among:int = -1):
	#if inventario.has(item_name):
		#inventario[item_name] -= among
	#else:
		#inventario[item_name] = among
	_change_item_num(item_name,among)
	_print_items()

func _change_item_num(item_name:String, among:int):
	if inventario.has(item_name):
		inventario[item_name] += among
	else:
		inventario[item_name] = among
	

func _print_items():
	print("INVENTORY:")
	for i in inventario.size():
		print(inventario.keys()[i] + " : " + str(inventario.values()[i]))
	print("\n")

func equip_item(item_name: String) -> void:
	if item_name == Items.ROPE:
		player.is_tied = true
		$"../FSM".change_to(STATE.TIED)
		# Modifica la maquina de estados a TIED
		#state_machine.change_to(STATE.TIED)
