extends Area3D

@export var target_scene := "res://src/scenes/nivel1.tscn"

var bodies_inside := 0
var prompt: Label

func _ready():
	print("🚪 PUERTA LISTA")
	prompt = get_tree().root.find_child("InteractionPrompt", true, false)
	if prompt:
		prompt.visible = false

func _on_body_entered(body):
	if body is CharacterBody3D:
		bodies_inside += 1
		if prompt:
			prompt.visible = true
		print("👤 DENTRO | TOTAL:", bodies_inside)

func _on_body_exited(body):
	if body is CharacterBody3D:
		bodies_inside = max(0, bodies_inside - 1)
		if bodies_inside == 0 and prompt:
			prompt.visible = false
		print("👤 FUERA | TOTAL:", bodies_inside)

func _process(_delta):
	if bodies_inside > 0 and Input.is_action_just_pressed("interact"):
		print(" ENTRANDO AL NIVEL")
		get_tree().change_scene_to_file(target_scene)
