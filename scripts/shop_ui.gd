extends Control


var shop_prices: Dictionary[String, int] = {
	"power": 10,
	"health": 5,
	"weapon1": 10,
	"weapon2": 20,
	"weapon3": 50,
	"weapon4": 75,
	"weapon5": 100,
	"weapon6": 125,
	"weapon7": 150,
	"weapon8": 200,
	"weapon9": 250,
	"weapon10": 350,
	"weapon11": 500
}


func _on_power_button_pressed() -> void:
	if GameState.get_scrap_amount() >= shop_prices.get("power"):
		GameState.subtract_scrap(shop_prices.get("power"))
		GameState.add_engine_power(500)
	else:
		print("Not enough scrap") #TODO Change to actual text


func _on_health_button_pressed() -> void:
	if GameState.get_scrap_amount() >= shop_prices.get("health"):
		GameState.subtract_scrap(shop_prices.get("health"))
		GameState.add_health(10)
	else:
		print("Not enough scrap") #TODO Change to actual text


func _on_weapon_button_1_pressed() -> void:
	if GameState.get_weapon_ownership("weapon1"):
		return
	
	if GameState.get_scrap_amount() >= shop_prices.get("weapon1"):
		GameState.subtract_scrap(shop_prices.get("weapon1"))
		GameState.add_weapon("weapon1")
	else:
		print("Not enough scrap") #TODO Change to actual text


func _on_weapon_button_2_pressed() -> void:
	if GameState.get_weapon_ownership("weapon3"):
		return
	
	if GameState.get_scrap_amount() >= shop_prices.get("weapon3"):
		GameState.subtract_scrap(shop_prices.get("weapon3"))
		GameState.add_weapon("weapon3")
	else:
		print("Not enough scrap") #TODO Change to actual text


func _on_weapon_button_3_pressed() -> void:
	pass


func _on_weapon_button_4_pressed() -> void:
	pass


func _on_weapon_button_5_pressed() -> void:
	pass


func _on_weapon_button_6_pressed() -> void:
	pass


func _on_weapon_button_7_pressed() -> void:
	pass


func _on_weapon_button_8_pressed() -> void:
	pass


func _on_weapon_button_9_pressed() -> void:
	pass


func _on_weapon_button_10_pressed() -> void:
	pass
