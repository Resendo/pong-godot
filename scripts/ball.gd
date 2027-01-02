extends CharacterBody2D

const BASE_SPEED = 600.0
const MAX_SPEED = 100.0
const MULTIPLIER = 1.05
const ANGLE = PI/3

@onready var paddle_hit_audio: AudioStreamPlayer2D = $"../PaddleHitAudio"
@onready var wall_hit_audio: AudioStreamPlayer2D = $"../WallHitAudio"
@onready var ball_out_audio: AudioStreamPlayer2D = $"../BallOutAudio"

func reset_ball() -> void:
	"""
	var viewport_size: Vector2 = get_viewport_rect().size
	var width: float = viewport_size.x
	var height: float = viewport_size.y
	"""
	
	# disable collisions to prevent clipping when repositioning
	collision_layer = 0
	collision_mask = 0
	
	position = Vector2(GameManager.WINDOW_WIDTH/2, GameManager.WINDOW_HEIGHT/2)
	reset_physics_interpolation()
	velocity = Vector2(0, 0)
	
	#reenable collisions
	collision_layer = 1
	collision_mask = 1
	
	await get_tree().create_timer(1.0, true).timeout
	
	velocity = Vector2([-1, 1].pick_random(), [-.8, .8].pick_random()).normalized() * BASE_SPEED * MULTIPLIER ** (GameManager.player_score + GameManager.enemy_score)

# Called when the node enters the scene tree for the first time.
func _ready() -> void: pass
	#await get_tree().create_timer(1.0).timeout
	# reset_ball()
	# pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	var col = move_and_collide(velocity * delta)
	
	"""
	if col:
		velocity = velocity.bounce(col.get_normal())
		
		# check if collision with paddle and collides in correct direction (front of paddle)
		if col.get_collider().is_in_group("player") && col.get_normal().x > 0 && col.get_normal().y == 0:
			velocity *= MULTIPLIER
	"""
	
	if col:
		var collider = col.get_collider()
		var normal = col.get_normal()
		
		if collider.is_in_group("horizontal_wall"): wall_hit_audio.play()
		
		if collider.is_in_group("player") || collider.is_in_group("enemy"):
			paddle_hit_audio.play()
			
			if abs(normal.x) >= abs(normal.y):
				# Horizontal paddle face.
				normal = Vector2(sign(normal.x), 0)
				velocity *= MULTIPLIER
			
			else:
				# Top or bottom paddle face.
				normal = Vector2(0, sign(normal.y))
		
		elif col.get_collider().is_in_group("player_wall"):
			ball_out_audio.play()
			GameManager.enemy_score += 1
			reset_ball()
		
		elif col.get_collider().is_in_group("enemy_wall"):
			ball_out_audio.play()
			GameManager.player_score += 1
			reset_ball()
		
		velocity = velocity.bounce(normal)
