extends Node

# Variables globales accesibles desde cualquier lugar del juego
var max_lives = 3
var current_lives = max_lives
var score = 0 # Inicializamos el puntaje

# ----------------------------------
# Funciones de Vidas
# ----------------------------------

# Llama a esta función cuando el jugador pierde una vida
func lose_life():
	current_lives -= 1
	
	# Notificar a la UI para que se actualice (¡importante para el HUD)
	emit_signal("lives_changed", current_lives) 
	
	if current_lives <= 0:
		game_over()
	else:
		# Aquí se puede agregar lógica de reinicio (cargar el nivel, mover al jugador al inicio, etc.)
		print("¡Perdiste una vida! Vidas restantes: " + str(current_lives))

# 
func game_over():
	print("¡Juego Terminado! Tu puntaje final es: " + str(score))
	# Aquí irá la lógica para mostrar la pantalla de Game Over y la tabla de posiciones


# Funciones de Puntaje

# Llama a esta función cuando el jugador derrota a un enemigo o recoge un ítem
func add_score(points: int):
	score += points
	emit_signal("score_changed", score) 
	print("Puntaje actual: " + str(score))

# Señales para comunicar cambios a la Interfaz de Usuario (HUD)
signal lives_changed(new_lives)
signal score_changed(new_score)
