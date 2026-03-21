extends Node2D

var stop_following = false

@export var player : CharacterBody2D
@export var follower : CharacterBody2D 
@export var hide : AnimationPlayer
@export var anim : AnimationPlayer
@onready var follower_sprite = follower.get_node("AnimatedSprite2D")
@onready var follower_collision = follower.get_node("CollisionShape2D")

@export var follow_distance = 20.0
@export var follow_speed = 5.0

var last_dir = Vector2.DOWN

func _process(delta):
	if !stop_following:
		if player.velocity.length() > 0:
			last_dir = player.velocity.normalized()
			follower.last_dir = last_dir

		var target_position = player.position - last_dir * follow_distance
		follower.position = follower.position.lerp(target_position, follow_speed * delta)

		update_animation()

func update_animation():
	if player.velocity.length() == 0:
		follower_sprite.stop()
		return

	if abs(last_dir.x) > abs(last_dir.y):
		if last_dir.x > 0:
			follower_sprite.play("walk_right")
		else:
			follower_sprite.play("walk_left")
	else:
		if last_dir.y > 0:
			follower_sprite.play("walk_down")
		else:
			follower_sprite.play("walk_up")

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

