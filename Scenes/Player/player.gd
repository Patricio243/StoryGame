class_name Player
extends CharacterBody2D

@export var sprite:AnimatedSprite2D
@export var flipnode:Node2D
@export var particles:GPUParticles2D
@export var items:Inventory

var walk_speed:int = 500
var jump_speed:int = -700
var fall_speed:int = 300

var is_tied:bool = false
var is_blinded:bool = false
var is_gagged:bool = false
var is_vibe:bool = false
