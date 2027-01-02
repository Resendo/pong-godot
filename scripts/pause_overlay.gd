extends CanvasLayer

func _on_resume_button_pressed() -> void:
	visible = false
	get_tree().paused = false

func _on_reset_button_pressed() -> void:
	GameManager.reset_game()

func _on_quit_button_pressed() -> void:
	get_tree().quit()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	visible = false
	get_tree().paused = false
