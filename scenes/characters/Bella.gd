extends CharacterBody2D

@onready var sprite = $AnimatedSprite2D

var last_dir = Vector2.DOWN  # updated from your main script if needed

func set_idle():
	# Choose idle based on last direction
	if abs(last_dir.x) > abs(last_dir.y):
		if last_dir.x > 0:
			sprite.play("idle_right")
		else:
			sprite.play("idle_left")
	else:
		if last_dir.y > 0:
			sprite.play("idle_down")
		else:
			sprite.play("idle_up")
		
