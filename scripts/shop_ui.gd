extends Control

var shop_prices: Dictionary[String, int] = {
	"power": 10,
	"health": 5,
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

func buy_weapon(weapon_id: String):
	if GameState.owned_weapons_count >= GameState.max_weapon_count:
		print("Too many weapons owned") #TODO Add message on screen
		return
	if GameState.get_weapon_ownership(weapon_id):
		print("Weapon already owned") #TODO Add message on screen
		return
	
	if GameState.get_scrap_amount() >= shop_prices.get(weapon_id):
		GameState.subtract_scrap(shop_prices.get(weapon_id))
		GameState.add_weapon(weapon_id)
	else:
		print("Not enough scrap") #TODO Add message on screen

func sell_weapon(weapon_id: String):
	if !GameState.get_weapon_ownership(weapon_id):
		print("Weapon not owned yet") #TODO Add message on screen
		return
	if GameState.owned_weapons_count <= GameState.min_weapon_count:
		print("Not able to sell more weapons") #TODO Add message on screen
		return
	
	GameState.remove_weapon(weapon_id)
	GameState.add_scrap(shop_prices.get(weapon_id) / 2)


func _on_power_button_gui_input(event: InputEvent) -> void:
	if event is not InputEventMouseButton:
		return
	if !event.pressed:
		return
	
	if event.button_index == MOUSE_BUTTON_LEFT:
		if GameState.engine_power >= GameState.max_engine_power:
			print("Too much engine power") #TODO Add message on screen
			return
		
		if GameState.get_scrap_amount() >= shop_prices.get("power"):
			GameState.subtract_scrap(shop_prices.get("power"))
			GameState.add_engine_power(100)
		else:
			print("Not enough scrap") #TODO Add message on screen
	elif event.button_index == MOUSE_BUTTON_RIGHT:
		if GameState.engine_power <= GameState.min_engine_power:
			print("Not able to sell more engine power") #TODO Add message on screen
			return
		
		if !GameState.engine_power <= 1000:
			GameState.subtract_engine_power(100)
			GameState.add_scrap(shop_prices.get("power") / 2)


func _on_health_button_gui_input(event: InputEvent) -> void:
	if event is not InputEventMouseButton:
		return
	if !event.pressed:
		return
	
	if event.button_index == MOUSE_BUTTON_LEFT:
		if GameState.player_health >= GameState.max_player_health:
			print("Too much max health") #TODO Add message on screen
			return
		
		if GameState.get_scrap_amount() >= shop_prices.get("health"):
			GameState.subtract_scrap(shop_prices.get("health"))
			GameState.add_health(20)
		else:
			print("Not enough scrap") #TODO Add message on screen
	elif event.button_index == MOUSE_BUTTON_RIGHT:
		if GameState.player_health <= GameState.min_player_health:
			print("Not able to sell more health") #TODO Add message on screen
			return
		
		GameState.subtract_health(20)
		GameState.add_scrap(shop_prices.get("health") / 2)


func _on_weapon_button_1_gui_input(event: InputEvent) -> void:
	if event is not InputEventMouseButton:
		return
	if !event.pressed:
		return
	
	if event.button_index == MOUSE_BUTTON_LEFT:
		buy_weapon("weapon2")
	elif event.button_index == MOUSE_BUTTON_RIGHT:
		sell_weapon("weapon2")


func _on_weapon_button_2_gui_input(event: InputEvent) -> void:
	if event is not InputEventMouseButton:
		return
	if !event.pressed:
		return
	
	if event.button_index == MOUSE_BUTTON_LEFT:
		buy_weapon("weapon3")
	elif event.button_index == MOUSE_BUTTON_RIGHT:
		sell_weapon("weapon3")


func _on_weapon_button_3_gui_input(event: InputEvent) -> void:
	if event is not InputEventMouseButton:
		return
	if !event.pressed:
		return
	
	if event.button_index == MOUSE_BUTTON_LEFT:
		buy_weapon("weapon4")
	elif event.button_index == MOUSE_BUTTON_RIGHT:
		sell_weapon("weapon4")

func _on_weapon_button_4_gui_input(event: InputEvent) -> void:
	if event is not InputEventMouseButton:
		return
	if !event.pressed:
		return
	
	if event.button_index == MOUSE_BUTTON_LEFT:
		buy_weapon("weapon5")
	elif event.button_index == MOUSE_BUTTON_RIGHT:
		sell_weapon("weapon5")


func _on_weapon_button_5_gui_input(event: InputEvent) -> void:
	if event is not InputEventMouseButton:
		return
	if !event.pressed:
		return
	
	if event.button_index == MOUSE_BUTTON_LEFT:
		buy_weapon("weapon6")
	elif event.button_index == MOUSE_BUTTON_RIGHT:
		sell_weapon("weapon6")


func _on_weapon_button_6_gui_input(event: InputEvent) -> void:
	if event is not InputEventMouseButton:
		return
	if !event.pressed:
		return
	
	if event.button_index == MOUSE_BUTTON_LEFT:
		buy_weapon("weapon7")
	elif event.button_index == MOUSE_BUTTON_RIGHT:
		sell_weapon("weapon7")


func _on_weapon_button_7_gui_input(event: InputEvent) -> void:
	if event is not InputEventMouseButton:
		return
	if !event.pressed:
		return
	
	if event.button_index == MOUSE_BUTTON_LEFT:
		buy_weapon("weapon8")
	elif event.button_index == MOUSE_BUTTON_RIGHT:
		sell_weapon("weapon8")


func _on_weapon_button_8_gui_input(event: InputEvent) -> void:
	if event is not InputEventMouseButton:
		return
	if !event.pressed:
		return
	
	if event.button_index == MOUSE_BUTTON_LEFT:
		buy_weapon("weapon9")
	elif event.button_index == MOUSE_BUTTON_RIGHT:
		sell_weapon("weapon9")


func _on_weapon_button_9_gui_input(event: InputEvent) -> void:
	if event is not InputEventMouseButton:
		return
	if !event.pressed:
		return
	
	if event.button_index == MOUSE_BUTTON_LEFT:
		buy_weapon("weapon10")
	elif event.button_index == MOUSE_BUTTON_RIGHT:
		sell_weapon("weapon10")


func _on_weapon_button_10_gui_input(event: InputEvent) -> void:
	if event is not InputEventMouseButton:
		return
	if !event.pressed:
		return
	
	if event.button_index == MOUSE_BUTTON_LEFT:
		buy_weapon("weapon11")
	elif event.button_index == MOUSE_BUTTON_RIGHT:
		sell_weapon("weapon11")
