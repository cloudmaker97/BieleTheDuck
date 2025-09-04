extends Node

@onready var creditsMenu: Control = $"."

func _ready() -> void:
	hideCreditsMenu()
	SignalBus.game_credits_opened.connect(showCreditsMenu)

func showCreditsMenu() -> void:
	creditsMenu.visible = true

func hideCreditsMenu() -> void:
	creditsMenu.visible = false

func closeCreditsMenu() -> void:
	hideCreditsMenu()
	SignalBus.game_credits_closed.emit()
