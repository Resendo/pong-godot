extends CanvasLayer

@onready var wl_label = $WinLossLabel

func show_win_loss_overlay(winner: String) -> void:
	visible = true
	wl_label.text = "GAME OVER\nWinner: " + winner

func _on_reset_button_pressed() -> void:
	GameManager.reset_game()

func _on_quit_button_pressed() -> void:
	get_tree().quit()

func _ready() -> void:
	visible = false
