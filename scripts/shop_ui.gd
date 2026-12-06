extends Control


var shop_prices: Dictionary[String, int] = {
	"power": 10,
	"health": 5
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
