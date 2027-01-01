extends CanvasLayer
@onready var texte : Label = $Boite/Texte
var etapes := [
	{"text": "Bienvenue soldat, votre objectif est simple : défendre cette zone !", "zone": Rect2(1710, 212, 210, 310)},
	{"text": "Pour cela, je mets à votre disposition des tours de défense\nà la pointe de la technologie.", "zone": Rect2(204, 345, 90, 110)},
	{"text": "En haut, vous voyez\nvos ressources,\nvos points de vie\net le nombre de vagues auxquelles survivre.", "zone": Rect2(1090, 30, 830, 150)},
	{"text": "Attention, ils arrivent, défendez-vous !", "zone": Rect2(0, 179, 120, 158)},
	{"text": "Vous pouvez aussi améliorer vos tours si vous possédez assez d'or.", "zone": null},
	{"text": "Bonne chance à vous, soldat !", "zone": null}
]
var index := 0

func _ready() -> void:
	if Global.tuto_vu:
		terminer()
		return
	$".".visible = true
	Engine.time_scale = 0
	afficher_etape()
	

func afficher_etape() -> void:
	var etape:Dictionary = etapes[index]
	texte.text = etape["text"]
	var a_une_zone: bool = etape["zone"] != null
	for cache in [$Haut, $Bas, $Gauche, $Droit]:
		cache.visible = a_une_zone
	if a_une_zone:
		mettre_en_valeur(etape["zone"])
	if index==3:
		Global.Factor = 1.5
		Global.tuto_on = false
	else :
		Global.Factor = 0
		Global.tuto_on = true

func mettre_en_valeur(zone: Rect2) -> void:
	var ecran := get_viewport().get_visible_rect().size
	placer($Haut, Rect2(0, 0, ecran.x, zone.position.y))
	placer($Bas, Rect2(0, zone.end.y, ecran.x, ecran.y - zone.end.y))
	placer($Gauche, Rect2(0, zone.position.y, zone.position.x, zone.size.y))
	placer($Droit, Rect2(zone.end.x, zone.position.y, ecran.x - zone.end.x, zone.size.y))

func placer(cache: ColorRect , r: Rect2):
	cache.position = r.position
	cache.size = r.size

func etape_suivante() -> void:
	index += 1
	if index >= etapes.size():
		terminer()
		return
	afficher_etape()
	

func terminer() -> void:
	Global.tuto_vu = true
	Global.tuto_on = false
	Global.Factor = 1
	$".".visible = false
	


func _on_suivant_pressed() -> void:
	etape_suivante()
