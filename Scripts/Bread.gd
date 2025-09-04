extends Node
class_name FallingBread

enum BreadState {
	Big,
	Medium,
	Low,
	Crumbs
}

@onready var breadSprite: AnimatedSprite2D = $RigidBody2D/Sprite
@onready var collisionShapeBread: CollisionShape2D = $RigidBody2D/CollisionBread
@export var breadState: BreadState = BreadState.Big

func _ready() -> void:
	playAnimation(breadState)

func playAnimation(targetState: BreadState):
	breadState = targetState
	match targetState:
		BreadState.Big:
			breadSprite.play("big")
		BreadState.Medium:
			breadSprite.play("medium")
		BreadState.Low:	
			breadSprite.play("low")
		BreadState.Crumbs:
			breadSprite.play("crumbs")
			await get_tree().create_timer(.7).timeout
			queue_free()
