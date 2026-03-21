extends Label

var time_left = 30 # Amount of time left in this run/level
var END_ROUND = 0 # Constant value where time has run out
#signal to activate "No" dialogue when its done

func _on_lv_1_timer_timeout():
	# Decrement the time left and end the game if time reaches END_GAME (0)
	time_left -= 1
	if time_left <= END_ROUND:
		time_left = END_ROUND
		# emit the signal here       end_game.emit()
		# basically make the bella wins dialogue show
		$/root/"level1 interactables"/Timer.stop()
		
	# Update the text based on timer's state
	text = "Find Bella: %s" % time_left
