extends CharacterBody2D

@export var speed = 50.0
@export var projectile_scene : PackedScene

var charging = false
var wheel_angle = 0.0

@onready var wheel = $"../UI/WheelUI"

func _physics_process(delta):

	var direction = Input.get_vector(
		"left",
		"right",
		"up",
        "down"
	)

	velocity = direction * speed

	move_and_slide()

func _process(delta):

	if Input.is_action_just_pressed("attack"):

		charging = true
		wheel_angle = 0

		wheel.show_wheel()

	if charging:

		wheel_angle += 360 * delta

		wheel.update_pointer(wheel_angle)

	if Input.is_action_just_released("attack") and charging:

		shoot()

		charging = false

		wheel.hide_wheel()

func shoot():

	var projectile = projectile_scene.instantiate()

	get_tree().current_scene.add_child(projectile)

	projectile.global_position = global_position

	var direction = (
		get_global_mouse_position()
		- global_position
	).normalized()

	var power = wheel.get_power()

	projectile.launch(direction, power)
