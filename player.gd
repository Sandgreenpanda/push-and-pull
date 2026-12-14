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

# Kinda funny to set a value that promises to be non zero to zero, but this only affects the initial spawn,
# it will never be zero again after it is first set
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

		var contact = test_move(global_transform, player_velocity, collision)
		
		if contact:
			var interacting_body = collision.get_collider()
			
			if interacting_body is RigidBody2D:
				
				if dir == 1:
					tile_velocity = Vector2(speed, 0)
				elif dir == 2:
					tile_velocity = Vector2(-speed, 0)
				elif dir == 3:
					tile_velocity = Vector2(0, speed)
				elif dir == 4:
					tile_velocity = Vector2(0, -speed)
					
					
				if !interacting_body.be_moved((-1) * collision.get_normal().normalized() * speed):
					# If the body will not move, neither can the player
					can_move = false




		# Basicly if we only have one set animation block where all options
		# Are mutualy exculsive, then diagonal animations will work
		if can_move:

			truepos += player_velocity
			truepos = truepos.clamp(indent, screen_size)
	
			position = truepos.snapped(Vector2(4, 4))
	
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
				
		
	
