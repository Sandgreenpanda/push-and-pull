extends Control


@export var tile_scene: PackedScene
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	get_tree()
	
	var tile = tile_scene.instantiate()
	add_child(tile)
	var tile2 = tile_scene.instantiate()
	tile2.position = Vector2(540, 570)
	tile2.truepos = Vector2(540, 570)
	add_child(tile2)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
