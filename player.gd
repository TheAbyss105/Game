extends CharacterBody2D


const SPEED = 300.0
@onready var animated_sprite = $AnimatedSprite2D
@onready var window_size: Vector2 = get_viewport_rect().size


var justRunning = false

func _ready() -> void:
	pass

func _physics_process(delta: float) -> void:

	#if Input.is_action_pressed("walk_right"):
		#position.x +=1
	#if Input.is_action_pressed("walk_left"):
		#position.x-=1
	#if Input.is_action_pressed("walk_up"):
		#position.y-=1
	#if Input.is_action_pressed("walk_down"):
		#position.y+=1
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("walk_left", "walk_right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	var ydirection := Input.get_axis("walk_up", "walk_down")
	if ydirection:
		velocity.y = ydirection * SPEED
	else:
		velocity.y = move_toward(velocity.x, 0, SPEED)
	
	if (velocity.x != 0) or (velocity.y != 0):
		if !justRunning:
			animated_sprite.set_frame(0)
		animated_sprite.play("walk")
		justRunning = true
	else:
		animated_sprite.stop()
		animated_sprite.set_frame(1)
		justRunning = false
		
	position = position.clamp(Vector2.ZERO, window_size)
	move_and_slide()
