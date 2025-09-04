extends Node
class_name AudioPlayer

@onready var menuSound: AudioStreamPlayer2D = $MenuSound
@onready var gameSound: AudioStreamPlayer2D = $GameSound
@onready var creditsSound: AudioStreamPlayer2D = $CreditsSound
@onready var volumeSlider: HSlider = $"../MainMenu/AudioControls/VolumeSlider"

const MIN_VOLUME: float = -60
const MAX_VOLUME: float = 5

func _ready() -> void:
	SignalBus.game_started.connect(startGameSound)
	SignalBus.game_paused.connect(startMenuSound)
	SignalBus.game_credits_opened.connect(startCreditsSound)
	SignalBus.game_credits_closed.connect(startMenuSound)
	volumeSlider.min_value = MIN_VOLUME
	volumeSlider.max_value = MAX_VOLUME
	volumeSlider.value = (MIN_VOLUME + MAX_VOLUME) / 2
	startMenuSound()

func startCreditsSound() -> void:
	menuSound.stop()
	gameSound.stop()
	creditsSound.play()

func startMenuSound() -> void:
	menuSound.play()
	gameSound.stop()
	creditsSound.stop()
	
func startGameSound() -> void:
	menuSound.stop()
	gameSound.play()
	creditsSound.stop()

func onVolumeSliderChanged(value: float) -> void:
	menuSound.volume_db = value
	gameSound.volume_db = value
	creditsSound.volume_db = value
