extends Control


const ESCENA_JUEGO_PATH = "res://src/scenes/mundo.tscn"


func _on_button_pressed():
	get_tree().change_scene_to_file(ESCENA_JUEGO_PATH)
	
func _on_button_2_pressed():
	print("Continuar partida: Se necesita lógica para cargar una partida guardada.")
	
func _on_button_3_pressed():
	print("Abrir menú de Opciones: Se necesita lógica para mostrar los ajustes.")
	
