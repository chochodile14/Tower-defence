extends Node2D
func _ready() -> void:
	Engine.time_scale = 1 # vitesse normale
	UiSfx.jouer("defaite")


func _on_restart_pressed() -> void:
	Global.life = 10
	Global.wave = 0
	Global.max_wave = 7
	Global.gold = 80
	Global.Factor = 1
	Global.tuto_on = false
	get_tree().change_scene_to_file("res://scene/game/game.tscn")


func _on_quit_pressed() -> void:
	get_tree().quit()
