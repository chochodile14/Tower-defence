extends Button
@onready var ButtonPause:= $"."
@onready var Statue = "Lecture"
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	ButtonPause.text = "❚❚"


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Global.tuto_on == true:
		Engine.time_scale = 0
	else:
		if Statue == "Pause":
			Engine.time_scale = 0
		if Statue == "Lecture":
			Engine.time_scale = Global.Factor


func _on_pressed() -> void:
	if Statue == "Pause":
		Statue = "Lecture"
		ButtonPause.text = "❚❚"
	elif Statue == "Lecture":
		Statue = "Pause"
		ButtonPause.text = "▶"
