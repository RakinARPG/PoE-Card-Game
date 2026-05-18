extends Resource
class_name LocationData

@export var location_name: String = "Unknown Location"
@export var effect_type: int = LocationEffect.NONE
@export var params: Dictionary = {}
@export_multiline var description: String = ""
@export var art: Texture2D


enum LocationEffect {
	NONE,
	FIRST_CARD_BONUS,        # First card played here gains +X Power
	DRAW_ON_REVEAL,          # When a card reveals here, draw X cards
	REVEAL_POWER_BONUS,      # Cards with REVEAL gain +X Power here
	ON_DESTROY_BUFF,         # When a card is destroyed here, buff an allied card
	CORRUPT_FIRST_CARD,      # The first card played here is Corrupted
	BLEED_BONUS,             # BLEED effects are stronger here
	DOUBLE_REVEAL,           # First REVEAL triggers twice
	DOUBLE_LAST_BREATH,      # LAST_BREATH triggers twice
	NO_DESTROY,              # Cards here cannot be destroyed
	FINAL_HIGHEST_POWER_DOUBLE # At end of game, highest Power card doubles
}
