extends CharacterBody2D

@export var speed: float = 70
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@export var tilemap_path: NodePath

@onready var tilemap: TileMap = get_node(tilemap_path)

var last_direction := "down"

func _physics_process(_delta: float) -> void:
	var direction := Vector2.ZERO

	if Input.is_action_pressed("left"):
		direction = Vector2.LEFT
		last_direction = "left"
	elif Input.is_action_pressed("right"):
		direction = Vector2.RIGHT
		last_direction = "right"
	if Input.is_action_pressed("up"):
		direction = Vector2.UP
		last_direction = "up"
	elif Input.is_action_pressed("down"):
		direction = Vector2.DOWN
		last_direction = "down"

	velocity = direction * speed
	move_and_slide()
	update_animation(direction)

func update_animation(direction: Vector2) -> void:
	var anim_name := ""
	
	if (sprite):	
		if direction == Vector2.ZERO:
			anim_name = "idle_" + last_direction
		else:
			anim_name = "walk_" + last_direction

		## prevents restarting the same anim every frame
		if sprite.animation != anim_name:
			sprite.play(anim_name)
	else:
		pass
		#print("Need animated sprite for this character. Sorry for spam")
