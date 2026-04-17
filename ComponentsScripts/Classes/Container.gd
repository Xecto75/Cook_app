class_name ContainerTool

var name: String
var type: Global.containers

var ingredients: Array
var temperature: int


func _init( _type: Global.containers, _ingredients: Array = [], _temperature: int = 0):
	var keys = Global.containers.keys()
	name = keys[_type].capitalize()
	type = _type
	ingredients = _ingredients
	temperature = _temperature
	
func change_temperature(new_temperature: int):
	if new_temperature == 0:
		#turn off
		return
	elif new_temperature > 0:
		temperature = new_temperature
	else:
		return
	return
	

func add_ingredients(new_ingredients: Array[Ingredient]):
	for ingredient in new_ingredients:
		ingredients.append(ingredient)
	return
		
func remove_ingredients(removed_ingredients: Array[Ingredient]):
	for ingredient in removed_ingredients:
		if ingredient in ingredients:
			ingredients.erase(ingredient)
		else:
			return
			#error a implementer
	return
	
	
	
	
		
