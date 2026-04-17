class_name MIX

var name: String
var container_type: Global.containers

var ingredients: Array[Ingredient]
var opacity: float
var color: Color


func _init( _container_type: Global.containers, _ingredients: Array[Ingredient], _opacity: float, _color: Color):
	container_type = _container_type
	ingredients = _ingredients
	opacity = _opacity
	color = _color
	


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
	
	
	
	
		
