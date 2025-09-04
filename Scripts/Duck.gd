extends Node2D

## Enumerations
enum DuckAnimation {
	Idle,
	Quaking
}

## Scene references
@onready var duckBody: AnimatedSprite2D = $Duck
@onready var duckBubble: AnimatedSprite2D = $Speech
@onready var quackTimer: Timer = $QuackTimer
@onready var quackPlayer: AudioStreamPlayer2D = $QuackSound


## Export variables
@export var animationState: DuckAnimation = DuckAnimation.Idle

func _ready() -> void:
	playAnimation(animationState)

## Play the animation of this scene by export variable
func playAnimation(targetState: DuckAnimation = DuckAnimation.Idle) -> void:
	match targetState:
		DuckAnimation.Idle:
			duckBody.play("idle")
			duckBubble.visible = false
		DuckAnimation.Quaking:
			duckBody.play("quak")
			duckBubble.visible = true
	animationState = targetState

func triggerMenuQuack() -> void:
	if animationState == DuckAnimation.Idle:
		playAnimation(DuckAnimation.Quaking)
		quackPlayer.play()
		await get_tree().create_timer(2).timeout
		playAnimation(DuckAnimation.Idle)

func onHitboxMouseEntered() -> void:
	triggerMenuQuack()

func onHitboxMouseLeaved() -> void:
	pass # Replace with function body.
