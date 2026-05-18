extends Node

# Cola de efectos pendientes.
# Cada elemento es un Dictionary con información del efecto.
var queue: Array[Dictionary] = []


func push_effect(type: int, source_card, target_location, params: Dictionary = {}) -> void:
	queue.append({
		"type": type,
		"source_card": source_card,
		"target_location": target_location,
		"params": params
	})


func resolve_all() -> void:
	var priorities = [
		CardData.Keyword.REVEAL,
		CardData.Keyword.ONGOING,
		CardData.Keyword.BLEED,
		CardData.Keyword.LAST_BREATH
	]

	for effect_type in priorities:
		for effect in queue:
			if effect["type"] == effect_type:
				_resolve_effect(effect)

	queue.clear()


func _resolve_effect(effect: Dictionary) -> void:
	match effect["type"]:
		CardData.Keyword.REVEAL:
			_resolve_reveal(effect)

		CardData.Keyword.ONGOING:
			_resolve_ongoing(effect)

		CardData.Keyword.BLEED:
			_resolve_bleed(effect)

		CardData.Keyword.LAST_BREATH:
			_resolve_last_breath(effect)

		CardData.Keyword.CORRUPT:
			_resolve_corrupt(effect)


func _resolve_reveal(effect: Dictionary) -> void:
	print("Resolving REVEAL:", effect["source_card"].card_name)


func _resolve_ongoing(effect: Dictionary) -> void:
	print("Resolving ONGOING:", effect["source_card"].card_name)


func _resolve_bleed(effect: Dictionary) -> void:
	print("Resolving BLEED:", effect["source_card"].card_name)


func _resolve_last_breath(effect: Dictionary) -> void:
	print("Resolving LAST_BREATH:", effect["source_card"].card_name)


func _resolve_corrupt(effect: Dictionary) -> void:
	print("Resolving CORRUPT:", effect["source_card"].card_name)
