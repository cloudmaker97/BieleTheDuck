extends Node

@onready var mainMenu: Control = $"."

func _ready() -> void:
	showMainMenu()
	get_parent().visible = true
	SignalBus.game_credits_closed.connect(showMainMenu)

func hideMainMenu() -> void:
	mainMenu.visible = false
	
func showMainMenu() -> void:
	mainMenu.visible = true

func onPlayButtonPressed() -> void:
	hideMainMenu()
	SignalBus.game_started.emit()

func onCreditsButtonPressed() -> void:
	hideMainMenu()
	SignalBus.game_credits_opened.emit()

func onExitButtonPressed() -> void:
	get_tree().quit()
