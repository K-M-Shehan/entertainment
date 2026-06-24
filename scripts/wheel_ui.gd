extends Control

@onready var pointer = $Pointer

func show_wheel():
	visible = true

func hide_wheel():
	visible = false

func update_pointer(angle):

	pointer.rotation_degrees = angle

func get_power():

	var a = fmod(pointer.rotation_degrees, 360)

	if a < 60 or a > 300:
		return 1.0

	elif a < 120 or a > 240:
		return 0.7

	else:
		return 0.4
