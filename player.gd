extends CharacterBody2D

@export var speed = 2  # How fast the player will move (pixels/sec).
var screen_size # Size of the game window.
var dir = 0
var truepos = Vector2(540, 360)
var player_velocity = Vector2.ZERO # The player's movement vector.
var interacting = false
var interacting_body = null
var prev_vel = Vector2.ZERO

# Kinda funny to set a value that promises to be non zero to zero, but this only affects the initial spawn,
# it will never be zero again after it is first set
var how_i_got_stuck_an_autobiography = Vector2.ZERO


func _ready():
	screen_size = get_viewport_rect().size


# Try this for size: Move. If inside, move cube. if cube no move, then move back.
func _process(delta):
	
	var ovlps = get_overlapping_bodies()
	
	if ovlps:
		interacting = true
	
		for interacting_body in ovlps:

			print("emmiting")
			#await interacting_body.get_pushed(position, how_i_got_stuck_an_autobiography)
			#push.emit(position, how_i_got_stuck_an_autobiography)
			
			print("Speed: " + str(speed))
			print("Vel: " + str(how_i_got_stuck_an_autobiography))

			interacting_body.truepos += how_i_got_stuck_an_autobiography
			interacting_body.truepos = interacting_body.truepos.clamp(Vector2.ZERO, screen_size)
			interacting_body.position = interacting_body.truepos.snapped(Vector2(4, 4))
			
	else:
		interacting = false
		#how_i_got_stuck_an_autobiography = Vector2.ZERO

	prev_vel = player_velocity
	player_velocity = Vector2.ZERO # The player's movement vector.
	

	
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
	
	
	
	if player_velocity.length() > 0:
		# TEST
		# THIS IS ALSO A TEST
		if interacting:
			player_velocity = how_i_got_stuck_an_autobiography
		else:
			player_velocity = player_velocity.normalized() * speed
		
		if prev_vel.length() == 0:
				how_i_got_stuck_an_autobiography = player_velocity
	
		# Basicly if we only have one set animation block where all options
		# Are mutualy exculsive, then diagonal animations will work
		if dir == 1:
			$player.play("right")
		elif dir == 2:
			$player.play("left")
		elif dir == 3:
			$player.play("down")
		elif dir == 4:
			$player.play("up")
	else:
		$player.play("idle")
		
	
		
	truepos += player_velocity
	truepos = truepos.clamp(Vector2.ZERO, screen_size)
	position = truepos.snapped(Vector2(4, 4))
	
