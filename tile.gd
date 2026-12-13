extends RigidBody2D

var speed = 200
var screen_size # Size of the game window.

# Starting pos
var truepos = Vector2(540, 440)

# Called when the node enters the scene tree for the first time.
func _ready():
	var player_node = get_parent().get_node_or_null("Area2D")
	
	speed = player_node.speed
	
	screen_size = get_viewport_rect().size
	position = truepos



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	pass
	
func move(vector) -> bool:
	
	var pos_before = truepos
	
	truepos += vector
	truepos = truepos.clamp(Vector2.ZERO, screen_size)
	
	position = truepos.snapped(Vector2(4, 4))
	
	if pos_before == truepos:
		return false
	else:
		return true
