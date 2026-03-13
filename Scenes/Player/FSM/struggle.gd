# En struggle.gd
extends GravityStateBase # o GravityStateBase si necesitas aplicar gravedad durante el forcejeo

var struggle_progress: float = 0.0
var struggle_max: float = 100.0

func start():
	struggle_progress = 0.0
	# player.sprite.play("struggle_animation") # Si cuentas con una animación en tu AnimatedSprite2D

func on_process(delta):
	# Opcional: Hacer que la barra de progreso decaiga con el tiempo si el jugador deja de presionar
	struggle_progress -= 20.0 * delta
	struggle_progress = clamp(struggle_progress, 0.0, struggle_max)

func on_input(event):
	# Usar el mismo botón designado para forcejear
	if event.is_action_pressed("ui_e"):
		struggle_progress += 25.0
		if struggle_progress >= struggle_max:
			_break_free()

func _break_free():
	# Se libera y restaura la movilidad
	player.is_tied = false
	
	# Opcional: Eliminar el ítem del inventario tras romperlo
	player.items.delete_item(Items.ROPE)
	
	# Regresa a los estados FREE
	state_machine.change_to(STATE.IDLE)
