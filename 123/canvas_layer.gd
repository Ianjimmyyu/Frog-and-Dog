extends CanvasLayer

var kill_count := 0
var time_left := 30.0   # 倒數 30 秒開始

@onready var kill_label := $UI/HBoxContainer/KillLabel
@onready var time_label := $UI/HBoxContainer/TimeLabel

func _process(delta):
	time_left -= delta
	time_left = max(time_left, 0)
	time_label.text = "Time Left: %.1fs" % time_left

	if time_left <= 0:
		game_over()

func add_kill():
	kill_count += 1
	kill_label.text = "Kills: %d" % kill_count

func game_over():
	get_tree().paused = true
	time_label.text = "Time's up!"
	
func _on_death():
	var ui = get_tree().get_root().get_node("MainScene/CanvasLayer")
	ui.add_kill()
	queue_free()
