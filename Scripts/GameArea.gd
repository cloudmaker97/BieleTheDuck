extends Node

@onready var spawnAreaShape: CollisionShape2D = $FallingBread/SpawnArea/SpawnAreaShape
@onready var spawnedObjects: Node2D = $FallingBread/Objects
@onready var spawnTimer: Timer = $FallingBread/SpawnTimer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	spawnRandomFallingBread()

func onCrumbAreaBodyEntered(body_rid: RID, body: Node2D, body_shape_index: int, local_shape_index: int) -> void:
	var fallingBread: FallingBread = body.get_parent()
	fallingBread.playAnimation(FallingBread.BreadState.Crumbs)

func spawnRandomFallingBread() -> void:
	var randomState = randi_range(0, FallingBread.BreadState.size() - 1)
	var breadScene: PackedScene = load("res://Scenes/Bread.tscn")
	var newBread: FallingBread = breadScene.instantiate()
	await get_tree().create_timer(.1).timeout
	var shapeSize: Vector2 = spawnAreaShape.shape.size
	var halfShape = shapeSize * .5
	var spawnVector = Vector2(
		randf_range(-halfShape.x + spawnAreaShape.global_position.x, halfShape.x + spawnAreaShape.global_position.x),
		randf_range(-halfShape.y + spawnAreaShape.global_position.y, halfShape.y + spawnAreaShape.global_position.y),
	)
	newBread.ready.connect(func():
		newBread.playAnimation(randi_range(0, FallingBread.BreadState.size() - 2))
	)
	newBread.global_position = spawnVector
	spawnedObjects.add_child(newBread)


func onSpawnTimerTimeout() -> void:
	spawnTimer.wait_time = randf_range(.5, 1.5)
	spawnRandomFallingBread()
