extends Node2D

var stop_following = false

@export var player : CharacterBody2D
@export var follower : CharacterBody2D 
@export var hide : AnimationPlayer
@export var anim : AnimationPlayer
@export var follow_distance = 20.0
@export var follow_speed = 5.0
var entered_1_already = false
var entered_2_already = false
var entered_3_already = false

func _on_level_1_body_entered(body):
	if !entered_1_already:
		if body.is_in_group("player"):
			follower.following = false
			entered_1_already = true
			stop_following = true
			Dialogic.start("start_level")
			anim.play("fade_black")
			hide.play("hide_first")

func freeze_player():
	player.set_process(false)
	player.set_physics_process(false)
		
func unfreeze_player():
	player.set_process(true)
	player.set_physics_process(true)



func _on_level_2_body_entered(body):
	if !entered_2_already:
		if body.is_in_group("player"):
			follower.following = false
			entered_2_already = true
			stop_following = true
			Dialogic.start("start_level")
			anim.play("fade_black")
			hide.play("hide_two")
			


func _on_level_3_body_entered(body):
	if !entered_3_already:
		if body.is_in_group("player"):
			follower.following = false
			entered_3_already = true
			stop_following = true
			Dialogic.start("start_level")
			anim.play("fade_black")
			hide.play("hide_three")
