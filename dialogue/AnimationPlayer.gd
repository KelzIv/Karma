extends AnimationPlayer


# Called when the node enters the scene tree for the first time.
func _ready():
	Dialogic.start("test timeline")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if Input.is_action_pressed("Dialogic Debug"):
		Dialogic.start("test timeline")
