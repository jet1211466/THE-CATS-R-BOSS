extends Node
# thanks gemini

var config = ConfigFile.new()
var path = "user://save.cfg"

func saveGame():
	config.set_value("gameItem", "apples", Itemssetter.apples)
	config.set_value("gameItem", "burritos", Itemssetter.burritos)
	config.set_value("gameSettings", "musicVolume", SoundVolumes.musicVolume)
	config.set_value("gameSettings", "sfxVolume", SoundVolumes.sfxVolume)
	config.set_value("gameSettings", "windowMode", WindowModeVariable.windowModeVal)
	config.set_value("gameSettings", "screnShake", ScreenShakeToggle.toggle)
	config.set_value("gameCurrent", "gold", Gold.gold)
	config.set_value("gameCurrent", "currentBoss", CurrentGameStatus.currentBoss)
	config.set_value("gameCurrent", "grumbletonHP", CurrentGameStatus.bossGrumbletonHP)
	config.set_value("gameCurrent", "lemonHP", CurrentGameStatus.bossLemonHP)
	config.set_value("gameCurrent", "cupcakeHP", CurrentGameStatus.bossCupcakeHP)
	config.set_value("gameCurrent", "currentGun", CurrentGameStatus.currentGun)
	config.set_value("gameCurrent", "strawberryGun", CurrentGameStatus.strawberryGunBought)
	config.set_value("gameCurrent", "vanillaGun", CurrentGameStatus.vanillaGunBought)
	config.save(path)

func loadGame():
	if config.load(path) == OK:
		Itemssetter.apples = config.get_value("gameItem", "apples", Itemssetter.apples)
		Itemssetter.burritos = config.get_value("gameItem", "burritos", Itemssetter.burritos)
		SoundVolumes.musicVolume = config.get_value("gameSettings", "musicVolume", SoundVolumes.musicVolume)
		SoundVolumes.sfxVolume = config.get_value("gameSettings", "sfxVolume", SoundVolumes.sfxVolume)
		WindowModeVariable.windowModeVal = config.get_value("gameSettings", "windowMode", WindowModeVariable.windowModeVal)
		ScreenShakeToggle.toggle = config.get_value("gameSettings", "screenShake", ScreenShakeToggle.toggle)
		Gold.gold = config.get_value("gameCurrent", "gold", Gold.gold)
		CurrentGameStatus.currentBoss = config.get_value("gameCurrent", "currentBoss", CurrentGameStatus.currentBoss)
		CurrentGameStatus.bossGrumbletonHP = config.get_value("gameCurrent", "grumbletonHP", CurrentGameStatus.bossGrumbletonHP)
		CurrentGameStatus.bossLemonHP = config.get_value("gameCurrent", "lemonHP", CurrentGameStatus.bossLemonHP)
		CurrentGameStatus.bossCupcakeHP = config.get_value("gameCurrent", "cupcakeHP", CurrentGameStatus.bossCupcakeHP)
		CurrentGameStatus.currentGun = config.get_value("gameCurrent", "currentGun", CurrentGameStatus.currentGun)
		CurrentGameStatus.strawberryGunBought = config.get_value("gameCurrent", "strawberryGun", CurrentGameStatus.strawberryGunBought)
		CurrentGameStatus.vanillaGunBought = config.get_value("gameCurrent", "vanillaGun", CurrentGameStatus.vanillaGunBought)


func _ready():
	loadGame()

func _notification(what):
	if what == NOTIFICATION_WM_CLOSE_REQUEST:
		saveGame()

func _exit_tree():
	saveGame()
