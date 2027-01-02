extends CharacterBody2D

var speed : float
var direction := 0.0

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	speed = GameManager.paddle_speed
	direction = Input.get_axis("ui_up", "ui_down")

func _physics_process(_delta: float) -> void:
	if direction:
		velocity.y = direction * speed
	else:
		velocity.y = move_toward(velocity.y, 0.0, speed)
	
	move_and_slide()
