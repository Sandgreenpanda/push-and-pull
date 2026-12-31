extends CharacterBody2D

@export var speed = 70  # How fast the player will move (pixels/sec).
var screen_size # Size of the game window.
var dir = 0

var move_time = 0
var schedualed_movement = Vector2.ZERO



func _ready():
	# Account for the size of sprites so they perfectly colide with the edge
	position = Vector2(540, 340)



# Try this for size: Move. If inside, move cube. if cube no move, then move back.
func _process(delta):
	dir = 0
	schedualed_movement = Vector2.ZERO
	if Input.is_action_pressed("move_right"):
		dir = 1
		schedualed_movement += Vector2(1, 0)
	if Input.is_action_pressed("move_left"):
		dir = 2
		schedualed_movement += Vector2(-1, 0)
	if Input.is_action_pressed("move_down"):
		dir = 3
		schedualed_movement += Vector2(0, 1)
	if Input.is_action_pressed("move_up"):
		dir = 4
		schedualed_movement += Vector2(0, -1)
		
		
	if move_time <= 0 && schedualed_movement != Vector2.ZERO:
		move_time = 1 # We do two passes of each move opperation, moving two engine
		# Pixels each time, thus achiving a speed of 1/2 a real pixel each tick
		
		if schedualed_movement.length() > 1:
			# If the player is moving diagonaly
			move_time = sqrt(2)
			
			
		var can_move = true
		
		# Where colision data is stored
		var collision = KinematicCollision2D.new()

		while can_move && test_move(Transform2D(rotation, scale, skew, position), schedualed_movement * 4, collision):
			
			var interacting_body = collision.get_collider()
			print(interacting_body)
			
			# So the next loop will not run into the same object
			add_collision_exception_with(interacting_body)

			
			if interacting_body != null && interacting_body is RigidBody2D:
				

				# 0 is itteration index
				if !interacting_body.be_moved(0, (-1) * collision.get_normal().normalized() * 4):
					# If the body will not move, neither can the player
					can_move = false
					
				
			elif interacting_body is TileMapLayer:
				can_move = false
			
		
		if can_move:
			position += schedualed_movement * 4
			
		collision = KinematicCollision2D.new()

		# Remove all exceptions for next loop
		for body in get_collision_exceptions():
			remove_collision_exception_with(body)

	elif move_time > 0:
		move_time -= delta * speed
		
	
	if dir == 0:
		$player.play("idle")
	elif dir == 1:
		$player.play("right")
	elif dir == 2:
		$player.play("left")
	elif dir == 3:
		$player.play("down")
	elif dir == 4:
		$player.play("up")
