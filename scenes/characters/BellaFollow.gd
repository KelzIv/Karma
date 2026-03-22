extends CharacterBody2D

@export var speed = 55
@export var iso: CharacterBody2D
@onready var agent = $NavigationAgent2D
@onready var bella_collision = $CollisionShape2D
@onready var sprite = $AnimatedSprite2D

var following = true

func _ready():
	# Disable collision so she doesn't get stuck
	bella_collision.disabled = true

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
		move_and_slide()
	else:
		bella_collision.disabled = false;
		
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
		

