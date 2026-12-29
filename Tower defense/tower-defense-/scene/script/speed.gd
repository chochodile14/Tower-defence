extends Button
@onready var ButtonSpeed := $"."

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Global.tuto_on == true:
		Global.Factor = 0
		ButtonSpeed.text = str(Global.Factor) + " X"
	else:
		ButtonSpeed.text = str(Global.Factor) + " X"
		if Global.Factor > 5:
			Global.Factor = 1
			Engine.time_scale = Global.Factor


func _on_pressed() -> void:
	Global.Factor += 1
	Engine.time_scale = Global.Factor
