extends CharacterBody2D

var speed : float
var direction := 0.0

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	speed = GameManager.paddle_speed

func _physics_process(_delta: float) -> void:
	var y_diff = GameManager.ball.position.y - position.y
	
	if abs(y_diff) > 64 - 2 * GameManager.BALL_RADIUS: direction = sign(y_diff)
	else: direction = 0
	
	if direction:
		velocity.y = direction * speed
	else:
		velocity.y = move_toward(velocity.y, 0.0, speed)
	
	move_and_slide()
