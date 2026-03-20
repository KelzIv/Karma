extends CharacterBody2D

@export var speed = 55
@export var iso: CharacterBody2D
@onready var agent = $NavigationAgent2D
@onready var bella_collision = $CollisionShape2D


func _ready():
	# Disable collision so she doesn't get stuck
	bella_collision.disabled = true

# Credits: https://www.youtube.com/watch?v=7ZAF_fn3VOc

func _physics_process(delta):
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
		
