extends Label

var time_alive: float = 0.0

func _process(delta):
	time_alive += delta
	text = "Time: " + str(int(time_alive)) + "s"
