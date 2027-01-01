extends Node
@onready var tuto_on := true
var tuto_vu := false 
@onready var Factor := 1
@onready var wave : int = 0
@onready var max_wave: int = 7
@onready var gold = 80
@onready var life = 10#juste pour les test normalment =10
@onready var mob_in_wave = 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass # la victoire est maintenant geree dans game.gd
