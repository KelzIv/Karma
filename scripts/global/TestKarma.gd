extends Node

## This script is for demonstrating the usage of PlayerKarma.gd and manual testing

func _process(delta):
	## Press UP ARROW to increment karma
	if Input.is_action_just_pressed("ui_up"):
		PlayerKarma.add(10)
		print("Karma added")
		PlayerKarma.karma_debug()
	
	## Press DOWN ARROW to decrement karma
	if Input.is_action_just_pressed("ui_down"):
		PlayerKarma.subtract(10)
		print("Karma reduced")
		PlayerKarma.karma_debug()
	
	## Press SPACE to verify player's karma state
	if Input.is_action_just_pressed("ui_accept"):
		var karma_state = PlayerKarma.check_state()
		if karma_state == PlayerKarma.State.GOOD:
			print("Player has good karma")
		elif karma_state == PlayerKarma.State.BAD:
			print("Player has bad karma")
		else:
			print("Player has neutral karma")
