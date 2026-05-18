extends Node

# Las 3 locations activas en la partida actual.
var active_locations: Array[LocationData] = []

# power[player_id][location_idx]
# player_id: 0 = jugador, 1 = oponente
# location_idx: 0, 1, 2
var power: Array = []


func start_game() -> void:
	_load_random_locations()
	_initialize_power()


func _load_random_locations() -> void:
	# Lista de las 10 locations disponibles.
	var all_locations: Array[LocationData] = [
		load("res://game/locations/TwilightStrand.tres"),
		load("res://game/locations/LioneyesWatch.tres"),
		load("res://game/locations/TheCoast.tres"),
		load("res://game/locations/PrisonersGate.tres"),
		load("res://game/locations/VaalPyramid.tres"),
		load("res://game/locations/TheDriedLake.tres"),
		load("res://game/locations/MalachaisLaboratory.tres"),
		load("res://game/locations/TempleOfAtzoatl.tres"),
		load("res://game/locations/OriathSquare.tres"),
		load("res://game/locations/MavensCrucible.tres")
	]

	all_locations.shuffle()

	# Tomar las primeras 3.
	active_locations = all_locations.slice(0, 3)

	print("Selected Locations:")
	for location in active_locations:
		print("- ", location.location_name)


func _initialize_power() -> void:
	# 2 jugadores × 3 locations
	power = [
		[0, 0, 0], # Player 0
		[0, 0, 0]  # Player 1
	]


func add_power(player_id: int, location_idx: int, amount: int) -> void:
	power[player_id][location_idx] += amount


func get_power(player_id: int, location_idx: int) -> int:
	return power[player_id][location_idx]


func get_winner(location_idx: int) -> int:
	var p0 = power[0][location_idx]
	var p1 = power[1][location_idx]

	if p0 > p1:
		return 0
	elif p1 > p0:
		return 1
	else:
		return -1 # empate


func calculate_final_winner() -> int:
	var player_0_wins := 0
	var player_1_wins := 0

	for i in range(3):
		var winner = get_winner(i)

		if winner == 0:
			player_0_wins += 1
		elif winner == 1:
			player_1_wins += 1

	if player_0_wins > player_1_wins:
		return 0
	elif player_1_wins > player_0_wins:
		return 1
	else:
		return -1 # empate global
