extends CharacterBody2D

@export var speed = 2  # How fast the player will move (pixels/sec).
var screen_size # Size of the game window.
var dir = 0
var truepos = Vector2(540, 360)
var player_velocity = Vector2.ZERO # The player's movement vector.
var interacting = false
var interacting_body = null
var prev_vel = Vector2.ZERO
var tile_velocity = 0
var indent = Vector2(20, 28)

var how_i_got_stuck_an_autobiography = Vector2.ZERO


func _ready():
	# Account for the size of sprites so they perfectly colide with the edge
	screen_size = get_viewport_rect().size - indent


# Try this for size: Move. If inside, move cube. if cube no move, then move back.
func _process(delta):
	player_velocity = Vector2.ZERO
	dir = 0
	
	
	if Input.is_action_pressed("move_right"):
		dir = 1
		player_velocity.x += 1
	if Input.is_action_pressed("move_left"):
		dir = 2
		player_velocity.x -= 1
	if Input.is_action_pressed("move_down"):
		dir = 3
		player_velocity.y += 1
	if Input.is_action_pressed("move_up"):
		dir = 4
		player_velocity.y -= 1
	
	player_velocity = player_velocity.normalized()*speed
	
	
	
	if player_velocity.length() > 0:

		
		var can_move = true
		
		# Where colision data is stored
		var collision = KinematicCollision2D.new()
		


		while test_move(Transform2D(rotation, scale, skew, truepos), player_velocity, collision):
			
			var interacting_body = collision.get_collider()
			
			# So the next loop will not run into the same object
			add_collision_exception_with(interacting_body)

			
			if interacting_body is RigidBody2D:

				# 0 is itteration index
				if !interacting_body.be_moved(0, (-1) * collision.get_normal().normalized() * speed):
					# If the body will not move, neither can the player
					can_move = false
			collision = KinematicCollision2D.new()
					
		# Remove all exceptions for next loop
		for body in get_collision_exceptions():
			remove_collision_exception_with(body)

		# Basicly if we only have one set animation block where all options
		# Are mutualy exculsive, then diagonal animations will work
		if can_move:

			truepos += player_velocity
			truepos = truepos.clamp(indent, screen_size)
	
			
	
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
				
	else:
		$player.play("idle")
		
	position = truepos.snapped(Vector2(4, 4))
				
		
	
