extends Node2D
@onready var animation : AnimatedSprite2D = $AnimatedSprite2D
var target_pos :Vector2
var start_pos : Vector2
@export var flight_time := 0.6
@export var arc_height := 60.0

func _ready() -> void:
	animation.visible = false

func launch(from : Vector2,to : Vector2) -> void:
	animation.visible = true
	animation.play("Base")
	target_pos = to
	start_pos = from
	var tween = create_tween()
	tween.tween_method(_on_progress,0.0,1.0,flight_time)
	tween.tween_callback(_explode)

func _on_progress(t: float):
	var pos = lerp(start_pos,target_pos,t)
	var hauteur = arc_height * (1 - t) * 4 * t
	pos.y -= hauteur
	global_position = pos

func _explode():
	animation.play("Explosion")
	await animation.animation_finished
	queue_free()
