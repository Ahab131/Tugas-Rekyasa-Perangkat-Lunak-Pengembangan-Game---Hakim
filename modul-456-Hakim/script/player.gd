extends CharacterBody2D

const SPEED = 200.0
const JUMP_VELOCITY = -550.0

@onready var anim = $AnimatedSprite2D

func _physics_process(delta: float) -> void:
	# === Add gravity ===
	if not is_on_floor():
		velocity += get_gravity() * delta

	# === Handle jump ===
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# === Handle movement ===
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
		anim.play("run") # Mainkan animasi run
		# Balik arah karakter
		anim.flip_h = direction < 0
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		anim.play("idle") # Mainkan animasi idle

	# === Handle jump animation ===
	if not is_on_floor():
		anim.play("jump")

	move_and_slide()
