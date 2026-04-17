class_name Ingredient

var name: String
var image: CompressedTexture2D
var quantity: int
var shape = Global.shapes.ORIGINAL
var unit: Global.units
var optional: bool


class Types:
	# base
	const egg = "Egg"
	const milk = "Milk"
	const butter = "Butter"
	const flour = "All-purpose Flour"
	const sugar = "Sugar"
	const salt = "Salt"
	const rice = "Rice"

	# fats / liquids
	const olive_oil = "Olive Oil"

	# cheese
	const cheddar = "Cheddar Cheese"
	const parmesan = "Parmesan Cheese"

	# vegetables
	const tomato = "Tomato"
	const carrot = "Carrot"
	const yellow_onion = "Yellow Onion"
	const garlic = "Garlic"
	const lettuce = "Lettuce"
	const banana = "Banana"

	# spices
	const black_pepper = "Black Pepper"
	const cinnamon = "cinnamon"
	const thyme = "Thyme"
	const paprika = "Paprika"

	# proteins
	const ground_beef = "Ground Beef"
	const chicken_breast = "Chicken Breast"

	# carbs (specific)
	const spaghetti = "Spaghetti"

	# extras
	const baking_powder = "Baking Powder"
	const vanilla_extract = "Vanilla Extract"
	const water = "Water"
	const chicken_broth = "Chicken Broth"
	const soy_sauce = "Soy Sauce"
	
static var ALL = [
	Types.egg,
	Types.milk,
	Types.butter,
	Types.flour,
	Types.sugar,
	Types.salt,
	Types.rice,

	Types.olive_oil,

	Types.cheddar,
	Types.parmesan,

	Types.tomato,
	Types.carrot,
	Types.yellow_onion,
	Types.garlic,
	Types.lettuce,
	Types.banana,

	Types.black_pepper,
	Types.cinnamon,
	Types.thyme,
	Types.paprika,

	Types.ground_beef,
	Types.chicken_breast,

	Types.spaghetti,

	Types.baking_powder,
	Types.vanilla_extract,
	Types.water,
	Types.chicken_broth,
	Types.soy_sauce
]


func _init(_name: String, _image: CompressedTexture2D, _quantity: int, _unit: Global.units, _optional: bool = 0):
	if not ALL.has(_name):
		push_error("Invalid ingredient: " + _name)
		return
	
	unit = _unit
	name = _name
	image = _image
	quantity = _quantity
	optional = _optional
	
func get_average_color() -> Color:
	if image == null:
		return Color.WHITE

	var img = image.get_image()

	var color_sum = Color(0,0,0)
	var pixel: Color
	var count = 0

	for x in range(0, img.get_width(), 4):
		for y in range(0, img.get_height(), 4):
			pixel = img.get_pixel(x, y)
			if pixel.a < 0.1:
				continue
			color_sum += img.get_pixel(x, y)
			count += 1


	return color_sum / count
