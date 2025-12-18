extends CharacterBody3D

# -------------------------
# CONFIG
# -------------------------
const SPEED := 5.0
const JUMP_VELOCITY := 4.5
@export var mouse_sensitivity := 0.002

# -------------------------
# NODOS
# -------------------------
@onready var anim_player: AnimationPlayer = $Knight/AnimationPlayer
@onready var neck: Node3D = $Neck

# -------------------------
# ESTADO
# -------------------------
var is_attacking := false
var is_jumping := false

# -------------------------
# READY
# -------------------------
func _ready():
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

	anim_player.animation_finished.connect(_on_animation_finished)

	if anim_player.has_animation("Idle"):
		anim_player.play("Idle")




func _input(event):
	if event is InputEventMouseMotion:
		rotate_y(-event.relative.x * mouse_sensitivity)
		neck.rotate_x(event.relative.y * mouse_sensitivity)

		neck.rotation.x = clamp(
			neck.rotation.x,
			deg_to_rad(-80),
			deg_to_rad(80)
		)


func _physics_process(delta):
	# Gravedad
	if not is_on_floor():
		velocity += get_gravity() * delta

	# SALTO
	if Input.is_action_just_pressed("jump") and is_on_floor() and not is_attacking:
		is_jumping = true
		velocity.y = JUMP_VELOCITY
		anim_player.play("Jump")

	# ATAQUE
	if Input.is_action_just_pressed("attack") and not is_attacking and not is_jumping:
		is_attacking = true
		anim_player.play("Attack")

	# Movimiento
	var input_dir := Input.get_vector(
		"move_left",
		"move_right",
		"move_forward",
		"move_backward"
	)

	var direction := (transform.basis * Vector3(
		input_dir.x,
		0,
		-input_dir.y
	)).normalized()

	if not is_attacking:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED

	move_and_slide()

	# -------------------------
	# ANIMACIONES BASE
	# -------------------------
	if is_attacking or is_jumping:
		return

	var speed := Vector2(velocity.x, velocity.z).length()

	if speed > 0.1:
		if anim_player.current_animation != "Walk":
			anim_player.play("Walk")
	else:
		if anim_player.current_animation != "Idle":
			anim_player.play("Idle")

# -------------------------
# EVENTO FIN ANIMACIÓN
# -------------------------
func _on_animation_finished(anim_name: String):
	if anim_name == "Attack":
		is_attacking = false

	if anim_name == "Jump":
		is_jumping = false
