extends Control

const tile_scene = preload("res://tile.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	spawn_tile(Vector2(540, 440))
	spawn_tile(Vector2(540, 572))
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func spawn_tile(pos):
	var tile = tile_scene.instantiate()
	tile.position = pos
	tile.truepos = pos
	add_child(tile)
	
