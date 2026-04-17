extends Resource
class_name add

static func execute(ingredients: Array[Ingredient], opacity: float, color: Color, container: ContainerTool):

	if container == null:
		return

	var all_ingredients: Array[Ingredient] = []

	# 🔥 récupérer ancien contenu
	for item in container.ingredients:
		if item is MIX:
			all_ingredients.append_array(item.ingredients)
		else:
			all_ingredients.append(item)

	# 🔥 ajouter nouveaux ingrédients
	all_ingredients.append_array(ingredients)

	# 🔥 créer le mix
	var mix = MIX.new(
		container.type,
		all_ingredients,
		opacity,
		color
	)

	# 🔥 remplacer contenu
	container.ingredients.clear()
	container.ingredients.append(mix)
