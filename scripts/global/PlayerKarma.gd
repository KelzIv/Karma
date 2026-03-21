extends Node
# Autoload script: This script must be enabled in Project / Project Settings / Autoload
# https://www.youtube.com/watch?v=09-aceKznw8

# Not necessarily needed but our code will look more readable when checking for karma state
enum State {
	GOOD = 1,
	NEUTRAL = 0,
	BAD = -1
}
const MAX_KARMA = 10 # For now
# This means the neutral range is from is +-2 
# example: if Karma is 0, it is neutral since it is karma<2 and karma>-2  
const NEUTRAL_RANGE = 2

## TODO: Talk about the range for these states 
## if karma > 0: GOOD
## if karma = 0: NEUTRAL
## if karma < 0: BAD
## PRIVATE VARIABLES: Do NOT change these variables in other scripts
# see https://docs.godotengine.org/en/stable/tutorials/scripting/gdscript/gdscript_styleguide.html#functions-and-variables
var _karma: int = 0
var _karma_state: State = State.NEUTRAL
# For debugging
var _karma_state_string: String = ""

## Initialize karma system
func _ready():
	print("Karma system ready")
	_karma = 0 # make sure it's 0
	Dialogic.signal_event.connect(_on_dialogic_signal)
	check_state()
	karma_debug()

## Increment player's karma by specified amount
func add(amount: int):
	assert(amount >= 0, "Only positive values allowed")
	_karma = clamp(_karma + amount, -MAX_KARMA, MAX_KARMA)
	check_state()
	karma_debug()
	
## Decrement player's karma by specified amount
func subtract(amount: int):
	assert(amount >= 0, "Only positive values allowed")
	_karma = clamp(_karma - amount, -MAX_KARMA, MAX_KARMA)
	check_state()
	karma_debug()

## Identify if the player is good, bad or neutral karma
## Returns 1 if good
## Returns 0 if neutral
## Returns -1 if bad 
func check_state() -> State:
	# TODO: The range is unbalanced, neutral karma can only be triggered when karma = 0
	if _karma < -NEUTRAL_RANGE:
		_karma_state = State.BAD
		_karma_state_string = "BAD"
	elif _karma > NEUTRAL_RANGE:
		_karma_state = State.GOOD
		_karma_state_string = "GOOD"
	else: # karma == is within the neutral range
		_karma_state = State.NEUTRAL
		_karma_state_string = "NEUTRAL"
	return _karma_state
	
func _on_dialogic_signal(arg):
	if arg == "increase":
		add(1)
	if arg == "decrease":
		subtract(1)

## Print the player's current karma level and state to the console
func karma_debug():

	print("Karma: " + str(_karma))
	print("State: " + str(_karma_state) + " " + _karma_state_string)
	
