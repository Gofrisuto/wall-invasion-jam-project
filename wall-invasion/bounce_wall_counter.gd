extends CanvasLayer

@export var BounceSpriteScene: PackedScene
@export var player: Node2D
var displayedWalls
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	
	_reDraw()
	
	
	
func _process(delta: float) -> void:
	if player.walls != displayedWalls:
		_reDraw()
	
func _reDraw()->void:
	
	for child in $Control/Rods.get_children():
		child.queue_free()
	displayedWalls = player.walls
	for walls in player.walls:
		var BounceSprite = BounceSpriteScene.instantiate()
		$Control/Rods.add_child(BounceSprite)
