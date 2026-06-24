extends CharacterBody2D

var direction = Vector2.ZERO
var speed = 0.0

func launch(dir, power):

	direction = dir

	speed = 500 * power

func _physics_process(delta):

	velocity = direction * speed

	move_and_slide()
