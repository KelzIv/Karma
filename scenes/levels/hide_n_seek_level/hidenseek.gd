extends Node2D

var stop_following = false

@export var player : CharacterBody2D
@export var follower : CharacterBody2D 
@export var hide : AnimationPlayer
@export var anim : AnimationPlayer
@export var follow_distance = 20.0
@export var follow_speed = 5.0
var entered_already = false

func _on_level_1_body_entered(body):
	if !entered_already:
		if body.is_in_group("player"):
			follower.following = false
			entered_already = true
			stop_following = true
			anim.play("fade_black")
			hide.play("hide_first")

func freeze_player():
	player.set_process(false)
	player.set_physics_process(false)
		
func unfreeze_player():
	player.set_process(true)
	player.set_physics_process(true)

