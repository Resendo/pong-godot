extends Node

const BALL_RADIUS = 16
const PADDLE_WIDTH = 64
const BORDER_WIDTH = 16
const WINDOW_WIDTH = 1280
const WINDOW_HEIGHT = 720
const BASE_PADDLE_SPEED = 500.0
const PADDLE_SPEED_MULTIPLIER = 1.05

var ball
var player
var enemy
var can_pause: bool = true
var countdown_label
var pause_overlay: CanvasLayer
var win_loss_overlay: CanvasLayer
var paddle_speed: float
var player_score: int = 0
var enemy_score: int = 0
var recovering_player := false
var recovering_enemy := false
var start_overlay: CanvasLayer

func paddle_clipped() -> void:
	# if (ball.position.x > enemy.position.x - PADDLE_WIDTH/2 - BALL_RADIUS || ball.position.x < player.position.x + PADDLE_WIDTH/2 + BALL_RADIUS) && (ball.position.y > WINDOW_HEIGHT - BALL_RADIUS - 32 || ball.position.y < BALL_RADIUS + 32):
	var corner = ""
	
	if ball.position.y > WINDOW_HEIGHT - BALL_RADIUS - BORDER_WIDTH: corner += "B"
	elif ball.position.y < BALL_RADIUS + BORDER_WIDTH: corner += "T"
	
	if ball.position.x > enemy.position.x - PADDLE_WIDTH/2 - BALL_RADIUS: corner += "R"
	elif ball.position.x < player.position.x + PADDLE_WIDTH/2 + BALL_RADIUS: corner += "L"
	
	if corner.length() == 2:
		if "R" in corner and not recovering_enemy:
			recovering_enemy = true
			enemy.position.y = WINDOW_HEIGHT/2

		elif "L" in corner and not recovering_player:
			recovering_player = true
			player.position.y = WINDOW_HEIGHT/2
	
	if ball.position.y > BALL_RADIUS + BORDER_WIDTH and ball.position.y < WINDOW_HEIGHT - BALL_RADIUS - BORDER_WIDTH:
		recovering_player = false
		recovering_enemy = false

func start_countdown() -> void:
	can_pause = false
	ball.velocity = Vector2.ZERO
	start_overlay.show()
	
	for message in ["READY", "SET", "GO!"]:
		countdown_label.text = message
		await get_tree().create_timer(1.0).timeout
	
	start_overlay.hide()
	ball.reset_ball()
	can_pause = true

func reset_game() -> void:
	player_score = 0
	enemy_score = 0

	recovering_player = false
	recovering_enemy = false

	get_tree().reload_current_scene()

func _on_scene_changed() -> void: # runs when new scene is active
	var scene = get_tree().current_scene
	
	ball = scene.find_child("Ball", true, false)
	player = scene.find_child("Player", true, false)
	enemy = scene.find_child("Enemy", true, false)
	countdown_label = scene.find_child("CountdownLabel", true, false)
	pause_overlay = scene.find_child("PauseOverlay", true, false)
	win_loss_overlay = scene.find_child("WinLossOverlay", true, false)
	start_overlay = scene.find_child("StartOverlay", true, false)

	recovering_player = false
	recovering_enemy = false
	
	start_countdown()

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	get_tree().scene_changed.connect(_on_scene_changed)
	_on_scene_changed()

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("quit"): get_tree().quit()
	if Input.is_action_just_pressed("reset"): reset_game()
	if can_pause && Input.is_action_just_pressed("pause"):
		if get_tree().paused:
			pause_overlay.visible = false
			get_tree().paused = false
		else:
			pause_overlay.visible = true
			get_tree().paused = true
	
	paddle_speed = BASE_PADDLE_SPEED * PADDLE_SPEED_MULTIPLIER ** (enemy_score + player_score)

	if abs(player_score - enemy_score) > 1 && (player_score > 9 || enemy_score > 9):
		win_loss_overlay.show_win_loss_overlay("Player (You)" if player_score > enemy_score else "Enemy")
		can_pause = false
		get_tree().paused = true
	
	if not is_instance_valid(ball) or not is_instance_valid(player) or not is_instance_valid(enemy):
		return
	
	# check if paddle clips with ball
	paddle_clipped()
