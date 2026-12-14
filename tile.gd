extends RigidBody2D

var speed = 200
var screen_size # Size of the game window.
var indent = Vector2(32, 32)
# Starting pos
var truepos = Vector2(540, 440)
var been_processed = false

# Called when the node enters the scene tree for the first time.
func _ready():
	#freeze = true
	var player_node = get_parent().get_node_or_null("CharacterBody2D")
	
	speed = player_node.speed
	
	screen_size = get_viewport_rect().size - indent
	position = truepos



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	pass
	
func be_moved(index, vector) -> bool:
	print(vector)
	been_processed = true
	
	var pos_before = truepos
	
	var collision = KinematicCollision2D.new()
	var can_move = true
	while test_move(Transform2D(rotation, scale, skew, truepos), vector, collision):
	 
		

		
		var interacting_body = collision.get_collider()
		add_collision_exception_with(interacting_body)
		
		if interacting_body is RigidBody2D && !interacting_body.been_processed:
			print("Exists... ")

			
			if !interacting_body.be_moved(index + 1, (-1) * collision.get_normal().normalized() * speed):
				print("o no ja ve are blocking!")
				# Variabel can be safely unset after recursive step
				
				# If the interacting body will not move, neither can this body
				can_move = false
		collision = KinematicCollision2D.new()
	
	# Remove all exceptions for next loop
	for body in get_collision_exceptions():
		remove_collision_exception_with(body)
	
	been_processed = false
	
	if can_move:
		print("index: " + str(index))
		#print(vector)
		truepos += vector
		truepos = truepos.clamp(indent, screen_size)

	
	position = truepos.snapped(Vector2(4, 4))
	if pos_before == truepos:
		
		return false
	else:
		return true
