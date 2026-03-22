extends StaticBody2D
@onready var collider = $CollisionShape2D



# Called when the node enters the scene tree for the first time.
func _ready():
	Dialogic.signal_event.connect(_on_dialogic_signal)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass

func _on_dialogic_signal(argument):
	if argument == "done":
		collider.disabled = true
	if argument == "start_level":
		collider.disabled = false
