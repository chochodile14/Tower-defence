class_name Tour
extends Node2D
var prix_amelio = 10
enum Type {SOLO,ZONE,RALENTI}
var type = Type.RALENTI
const MAX_ECLAIRS := 5
const MAX_MAGICAL := 1
const MAX_BOMBER := 1
var eclairs: Array = []
var Magicals: Array = []
var Bomber: Array = []
@export var degats := 5
@onready var sprit : AnimatedSprite2D = $AnimatedSprite2D
@onready var portee: Area2D = $Portee
@onready var cadence: Timer = $Timer
const magical := preload("res://scene/projectil/magic_projectile.tscn")
const bomber := preload("res://scene/projectil/projectile_bombe.tscn")
const light := preload("res://scene/projectil/projectil_light.tscn")
const NIVEAU_MAX := 5
var niveau := 0
var niveau_futur = niveau +1
var facteur_ralenti := 0.4


func _ready() -> void:
	cadence.timeout.connect(_tirer)
	add_to_group("tour")
	match type :
		Type.SOLO: 
			sprit.play("Archer")
			degats = 14
		Type.ZONE: 
			sprit.play("Bomber")
			degats = 8
		Type.RALENTI: 
			sprit.play("Light")
			degats = 1

func _tirer() -> void:
	var cible = _enemis_en_portee()
	if cible.is_empty():
		return
	match type:
		Type.SOLO:
			var magicals := magical.instantiate()
			add_child(magicals)
			magicals.launch(global_position,cible[0].global_position)
			_blesser_apres(cible[0], degats, magicals.flight_time)
			Magicals.append(magicals)
			Magicals = Magicals.filter(func(e): return is_instance_valid(e))
			while Magicals.size() > MAX_MAGICAL:
				var vieux = Magicals.pop_front()
				if is_instance_valid(vieux):
					vieux.queue_free()
		Type.ZONE:
			for c in cible:
				var bombers:= bomber.instantiate()
				add_child(bombers)
				bombers.launch(global_position,c.global_position)
				_blesser_apres(c, degats, bombers.flight_time)
				Bomber.append(bombers)
				Bomber = Bomber.filter(func(e): return is_instance_valid(e))
				while Bomber.size() > MAX_BOMBER:
					var vieux = Bomber.pop_front()
					if is_instance_valid(vieux):
						vieux.queue_free()
		Type.RALENTI:
			cible[0].take_dammage(degats)
			for c in cible:
				c._ralentir(facteur_ralenti, 2.0)
				var eclaire := light.instantiate()
				add_child(eclaire)
				eclaire.launch(c.global_position)
				eclairs.append(eclaire)   
				eclairs = eclairs.filter(func(e): return is_instance_valid(e))
				while eclairs.size() > MAX_ECLAIRS:
					var vieux = eclairs.pop_front()
					if is_instance_valid(vieux):
						vieux.queue_free()

#	print("tick | zones: ", portee.get_overlapping_areas(), " | corps: ", portee.get_overlapping_bodies())



func _blesser_apres(cible, montant, delai):
	await get_tree().create_timer(delai).timeout
	if is_instance_valid(cible) and not cible.fini:
		cible.take_dammage(montant)

func _enemis_en_portee():
	var liste = []
	for corps in portee.get_overlapping_areas():
		if corps.is_in_group("ennemis") and not corps.fini:
			liste.append(corps)
	liste.sort_custom(func(a, b): return a.get_parent().progress > b.get_parent().progress)
	return liste
#-------------------------------------------------------------------------------
#Fonction d'amelio
#-------------------------------------------------------------------------------



func ameliorer():
	niveau +=1
	match type :
		Type.SOLO , Type.ZONE :
			degats +=3
		Type.RALENTI:
			facteur_ralenti = maxf(facteur_ralenti - 0.08, 0.1)
	cadence.wait_time *= 0.85
	sprit.scale *= 1.1
	Global.gold -= prix_amelio
	prix_amelio = 30 * niveau
	if niveau_futur != NIVEAU_MAX:
		niveau_futur +=1


func _action_amelio():
	if niveau >= NIVEAU_MAX :
		UiSfx.jouer("refus")
		return
	elif Global.gold >= prix_amelio :
		UiSfx.jouer("amelio")
		ameliorer()
	else:
		print("pas asser d'or")
		UiSfx.jouer("refus")
	print("niv ", niveau, " | dégâts ", degats, " | cadence ", cadence.wait_time)

func texte_stat_actuelle() -> String:
	match type:
		Type.SOLO, Type.ZONE:
			return "Degats: %d" % degats
		Type.RALENTI:
			return "Ralenti: %d%%" % int((1.0 - facteur_ralenti )*100)
	return""


func texte_stat_future() -> String:
	if niveau >= NIVEAU_MAX:
		return "MAX"
	match type:
		Type.SOLO, Type.ZONE:
			return "Dégats: %d" % (degats + 3)
		Type.RALENTI:
			return "Ralenti: %d%%" % int((1.0 - maxf(facteur_ralenti - 0.08, 0.1)) * 100)
	return ""


func texte_prix() -> String:
	if niveau >= NIVEAU_MAX:
		return ""
	return "Prix: %d" % prix_amelio

func valeur_prix_amelio():
	return prix_amelio
