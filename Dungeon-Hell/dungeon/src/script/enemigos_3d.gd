extends CharacterBody3D

@export var speed := 2.5
@export var attack_distance := 1.5

@onready var nav: NavigationAgent3D = $NavigationAgent3D
@onready var anim: AnimationPlayer = $AnimationPlayer
@onready var detection_area: Area3D = $Area3D

var player: CharacterBody3D = null
var state := "idle"

func _ready():
	print("👾 Enemigo listo")
	detection_area.body_entered.connect(_on_body_entered)
	detection_area.body_exited.connect(_on_body_exited)
	anim.play("idle")

func _physics_process(delta):
	if player == null:
		state = "idle"
		anim_play("idle")
		return

	var distance = global_position.distance_to(player.global_position)

	if distance > attack_distance:
		state = "chase"
		chase_player(delta)
	else:
		state = "attack"
		attack()

func chase_player(delta):
	nav.target_position = player.global_position
	var next_pos = nav.get_next_path_position()
	var dir = (next_pos - global_position).normalized()

	velocity.x = dir.x * speed
	velocity.z = dir.z * speed

	look_at(Vector3(player.global_position.x, global_position.y, player.global_position.z))
	move_and_slide()

	anim_play("Walk")

func attack():
	velocity = Vector3.ZERO
	move_and_slide()

	if not anim.is_playing():
		anim_play("Attack_puño")

func anim_play(name: String):
	if anim.current_animation != name:
		anim.play(name)

func _on_body_entered(body):
	if body.is_in_group("player"):
		print("🎯 Player detectado")
		player = body

func _on_body_exited(body):
	if body == player:
		print("👋 Player fuera de rango")
		player = null


func _on_area_3d_body_entered(body: Node3D) -> void:
	pass # Replace with function body.


func _on_area_3d_body_exited(body: Node3D) -> void:
	pass # Replace with function body.
