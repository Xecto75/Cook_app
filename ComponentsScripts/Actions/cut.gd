extends Resource


class_name cut

static func execute(ingredients: Array[Ingredient], shape: Global.shapes):
	for ingredient in ingredients:
		ingredient.shape = shape
	return
