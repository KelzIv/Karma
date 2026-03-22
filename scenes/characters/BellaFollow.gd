extends CharacterBody2D

@export var speed = 60
@export var iso: CharacterBody2D
@onready var agent = $NavigationAgent2D
@onready var bella_collision = $CollisionShape2D
@onready var sprite = $AnimatedSprite2D

var following = true

func _ready():
	# Disable collision so she doesn't get stuck
	bella_collision.disabled = true
	position = iso.position
	Dialogic.signal_event.connect(_on_dialogic_signal)


# Credits: https://www.youtube.com/watch?v=7ZAF_fn3VOc

func _physics_process(delta):
	if following:
		# Calculate distance from iso
		var distance_to_target = global_position.distance_to(iso.global_position)
		if distance_to_target >= 30: # Bella will stop if distance to Iso is < 30
			## Follow iso
			agent.target_position = iso.global_position
			var next_pos = agent.get_next_path_position()
			velocity = global_position.direction_to(next_pos) * speed
		else: # Smooth stop
			velocity = velocity.move_toward(Vector2.ZERO, 100 * delta)
		
		update_animation()
		move_and_slide()
	else:
		## Time to hide!
		sprite.play("idle_right") # (hard coded) TODO Bella will always look to the right when hiding
		sprite.stop()
		velocity = Vector2.ZERO
		bella_collision.disabled = false
	
func update_animation():
	if velocity.length() > 0:
		if abs(velocity.y) > abs(velocity.x):
			if velocity.y < 0:
				sprite.play("walk_up")
			else:
				sprite.play("walk_down")
		else:
			if velocity.x > 0:
				sprite.play("walk_right")
			else:
				sprite.play("walk_left")
	else:
		sprite.play("idle_down") # good for now
		
func _on_dialogic_signal(argument):
	if argument == "done":
		following = true
		bella_collision.disabled = true
