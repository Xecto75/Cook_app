class_name RecipeBuilder


static func get_all_recipes() -> Array[Recipe]:
	return [
		bolognese_spaghetti(),
		garlic_soy_chicken_bowl(),
		creamy_tomato_soup(),
		creamy_tomato_egg_pasta()
		
	]
static func get_fake_recipes() -> Array[Recipe]:
	return [
		creamy_tomato_egg_pasta(),
		fake("Chicken Alfredo"),
		fake("Beef Stir Fry"),
		fake("Grilled Cheese"),
		fake("Pancakes"),
		fake("Caesar Salad"),
		fake("Fried Rice"),
		fake("Omelette"),
		fake("Mac and Cheese"),
		fake("Tuna Sandwich"),
		fake("Veggie Wrap"),
		fake("BBQ Chicken"),
		fake("Shrimp Pasta"),
		fake("Tomato Bruschetta"),
		fake("French Toast"),
		fake("Chicken Curry"),
		fake("Fish Tacos"),
		fake("Stuffed Peppers"),
		fake("Mushroom Risotto"),
		fake("Egg Fried Noodles"),
		fake("Chocolate Cake"),
		fake("Tuna Sandwich"),
		fake("Veggie Wrap"),
		fake("BBQ Chicken"),
		fake("Shrimp Pasta"),
		fake("Tomato Bruschetta"),
		fake("French Toast"),
		fake("Chicken Curry"),
		fake("Fish Tacos"),
		fake("Stuffed Peppers"),
		fake("Mushroom Risotto"),
		fake("Egg Fried Noodles"),
		fake("Chocolate Cake")
	]


static func fake(name: String) -> Recipe:
	var path = "res://Assets/UI/Thumbnails/%s.png" % name.to_lower().replace(" ", "_")
	var img = load(path)

	return Recipe.new(
		name,
		"",
		img,
		[], # ingredients
		[]  # steps
	)


static func bolognese_spaghetti() -> Recipe:
	var img = load("res://Assets/UI/Thumbnails/bolognese_spaghetti.png")
	var ground_beef = Ingredient.new(Ingredient.Types.ground_beef, load("res://Assets/Ingredients/ground_beef.png"), 300, Global.units.GRAM)
	var onion = Ingredient.new(Ingredient.Types.yellow_onion, load("res://Assets/Ingredients/onion.png"), 1, Global.units.UNIT)
	var garlic = Ingredient.new(Ingredient.Types.garlic, load("res://Assets/Ingredients/garlic.png"), 3, Global.units.UNIT)
	var tomato = Ingredient.new(Ingredient.Types.tomato, load("res://Assets/Ingredients/tomato.png"), 4, Global.units.UNIT)
	var spaghetti = Ingredient.new(Ingredient.Types.spaghetti, load("res://Assets/Ingredients/spaghetti.png"), 250, Global.units.GRAM)
	var oil = Ingredient.new(Ingredient.Types.olive_oil, load("res://Assets/Ingredients/oil.png"), 2, Global.units.TABLE)
	var salt = Ingredient.new(Ingredient.Types.salt, load("res://Assets/Ingredients/salt.png"), 1, Global.units.TEA)
	var pepper = Ingredient.new(Ingredient.Types.black_pepper, load("res://Assets/Ingredients/pepper.png"), 1, Global.units.TEA)
	var milk = Ingredient.new(Ingredient.Types.milk, load("res://Assets/Ingredients/milk.png"), 125, Global.units.ML)
	var water = Ingredient.new(Ingredient.Types.water, load("res://Assets/Ingredients/water.png"), 1200, Global.units.ML)

	var pan = ContainerTool.new(Global.containers.PAN)
	var pot = ContainerTool.new(Global.containers.POT)
	var bowl = ContainerTool.new(Global.containers.BOWL)
	var plate = ContainerTool.new(Global.containers.PLATE)

	var s1 = Step.new(1, "Dice onion", [], 1, [
		{ "type": Global.actions.CUT, "ingredients": [onion], "shape": Global.shapes.DICED }
	])

	var s2 = Step.new(2, "Mince garlic", [], 1, [
		{ "type": Global.actions.CUT, "ingredients": [garlic], "shape": Global.shapes.MINCED }
	])

	var s3 = Step.new(3, "Dice tomato", [], 1, [
		{ "type": Global.actions.CUT, "ingredients": [tomato], "shape": Global.shapes.DICED }
	])

	var s4 = Step.new(4, "Heat pan", [], 1, [
		{ "type": Global.actions.COOK, "container": pan, "temperature": 3 }
	])

	var s5 = Step.new(5, "Add oil to pan", [], 1, [
		{ "type": Global.actions.ADD, "ingredients": [oil], "container": pan }
	])

	var s6 = Step.new(6, "Let oil heat", [], 1, [
		{ "type": Global.actions.WAIT, "time": 30 }
	])

	var s7 = Step.new(7, "Add onion to pan", [], 1, [
		{ "type": Global.actions.ADD, "ingredients": [onion], "container": pan }
	])

	var s8 = Step.new(8, "Add garlic to pan", [], 1, [
		{ "type": Global.actions.ADD, "ingredients": [garlic], "container": pan }
	])

	var s9 = Step.new(9, "Reduce the heat", [], 1, [
		{ "type": Global.actions.COOK, "container": pan, "temperature": 2 }
	])

	var s10 = Step.new(10, "Wait for aromatics", [], 1, [
		{ "type": Global.actions.WAIT, "time": 60 }
	])

	var s11 = Step.new(11, "Add beef to pan", [], 1, [
		{ "type": Global.actions.ADD, "ingredients": [ground_beef], "container": pan }
	])

	var s12 = Step.new(12, "Cook beef", [], 1, [
		{ "type": Global.actions.COOK, "container": pan, "temperature": 3 }
	])

	var s13 = Step.new(13, "Wait for beef", [], 1, [
		{ "type": Global.actions.WAIT, "time": 120 }
	])

	var s14 = Step.new(14, "Add tomato to pan", [], 1, [
		{ "type": Global.actions.ADD, "ingredients": [tomato], "container": pan }
	])

	var s15 = Step.new(15, "Season sauce", [], 1, [
		{ "type": Global.actions.ADD, "ingredients": [salt, pepper], "container": pan }
	])

	var s16 = Step.new(16, "Simmer sauce", [], 1, [
		{ "type": Global.actions.COOK, "container": pan, "temperature": 2 }
	])

	var s17 = Step.new(17, "Wait for sauce", [], 1, [
		{ "type": Global.actions.WAIT, "time": 300 }
	])

	var s18 = Step.new(18, "Add milk to sauce", [], 1, [
		{ "type": Global.actions.ADD, "ingredients": [milk], "container": pan }
	])

	var s19 = Step.new(19, "Simmer milk in sauce", [], 1, [
		{ "type": Global.actions.COOK, "container": pan, "temperature": 1 }
	])

	var s20 = Step.new(20, "Wait after milk", [], 1, [
		{ "type": Global.actions.WAIT, "time": 120 }
	])

	var s21 = Step.new(21, "Fill pot with water", [], 2, [
		{ "type": Global.actions.ADD, "ingredients": [water], "container": pot }
	])

	var s22 = Step.new(22, "Boil water", [], 2, [
		{ "type": Global.actions.COOK, "container": pot, "temperature": 4 }
	])

	var s23 = Step.new(23, "Wait for boiling water", [], 2, [
		{ "type": Global.actions.WAIT, "time": 300 }
	])

	var s24 = Step.new(24, "Add spaghetti to pot", [], 1, [
		{ "type": Global.actions.ADD, "ingredients": [spaghetti], "container": pot }
	])

	var s25 = Step.new(25, "Cook spaghetti", [], 1, [
		{ "type": Global.actions.COOK, "container": pot, "temperature": 3 }
	])

	var s26 = Step.new(26, "Wait for spaghetti", [], 1, [
		{ "type": Global.actions.WAIT, "time": 600 }
	])

	var s27 = Step.new(27, "Mix pasta into sauce", [], 1, [
		{ "type": Global.actions.MIX, "ingredients": [spaghetti, ground_beef, tomato], "container": pan }
	])

	var s28 = Step.new(28, "Serve bolognese", [], 1, [
		{ "type": Global.actions.SERVE, "ingredients": [spaghetti], "container": plate }
	])

	s5.dependency = deps([s4])
	s6.dependency = deps([s5])
	s7.dependency = deps([s1, s6])
	s8.dependency = deps([s2, s7])
	s9.dependency = deps([s8])
	s10.dependency = deps([s9])
	s11.dependency = deps([s10])
	s12.dependency = deps([s11])
	s13.dependency = deps([s12])
	s14.dependency = deps([s3, s13])
	s15.dependency = deps([s14])
	s16.dependency = deps([s15])
	s17.dependency = deps([s16])
	s18.dependency = deps([s17])
	s19.dependency = deps([s18])
	s20.dependency = deps([s19])
	s22.dependency = deps([s21])
	s23.dependency = deps([s22])
	s24.dependency = deps([s23])
	s25.dependency = deps([s24])
	s26.dependency = deps([s25])
	s27.dependency = deps([s20, s26])
	s28.dependency = deps([s27])

	return Recipe.new(
		"Bolognese Spaghetti",
		"Slow layered meat sauce with pasta.",
		img,
		[ground_beef, onion, garlic, tomato, spaghetti, oil, salt, pepper, milk, water],
		[s1, s2, s3, s4, s5, s6, s7, s8, s9, s10, s11, s12, s13, s14, s15, s16, s17, s18, s19, s20, s21, s22, s23, s24, s25, s26, s27, s28]
	)


static func garlic_soy_chicken_bowl() -> Recipe:
	var chicken = Ingredient.new(Ingredient.Types.chicken_breast, load("res://Assets/Ingredients/ground_beef.png"), 300, Global.units.GRAM)
	var onion = Ingredient.new(Ingredient.Types.yellow_onion, load("res://Assets/Ingredients/ground_beef.png"), 1, Global.units.UNIT)
	var garlic = Ingredient.new(Ingredient.Types.garlic, load("res://Assets/Ingredients/ground_beef.png"), 3, Global.units.UNIT)
	var soy = Ingredient.new(Ingredient.Types.soy_sauce, load("res://Assets/Ingredients/ground_beef.png"), 3, Global.units.TABLE)
	var water = Ingredient.new(Ingredient.Types.water, load("res://Assets/Ingredients/ground_beef.png"), 200, Global.units.ML)
	var oil = Ingredient.new(Ingredient.Types.olive_oil, load("res://Assets/Ingredients/ground_beef.png"), 1, Global.units.TABLE)
	var salt = Ingredient.new(Ingredient.Types.salt, load("res://Assets/Ingredients/ground_beef.png"), 1, Global.units.TEA)
	var pepper = Ingredient.new(Ingredient.Types.black_pepper, load("res://Assets/Ingredients/ground_beef.png"), 1, Global.units.TEA)

	var pan = ContainerTool.new(Global.containers.PAN)
	var pot = ContainerTool.new(Global.containers.POT)
	var bowl = ContainerTool.new(Global.containers.BOWL)
	var plate = ContainerTool.new(Global.containers.PLATE)

	var s1 = Step.new(1, "Cut chicken", [], 1, [
		{ "type": Global.actions.CUT, "ingredients": [chicken], "shape": Global.shapes.DICED }
	])

	var s2 = Step.new(2, "Slice onion", [], 1, [
		{ "type": Global.actions.CUT, "ingredients": [onion], "shape": Global.shapes.MINCED }
	])

	var s3 = Step.new(3, "Mince garlic", [], 1, [
		{ "type": Global.actions.CUT, "ingredients": [garlic], "shape": Global.shapes.MINCED }
	])

	var s4 = Step.new(4, "Heat pan", [], 1, [
		{ "type": Global.actions.COOK, "container": pan, "temperature": 3 }
	])

	var s5 = Step.new(5, "Add oil to pan", [], 1, [
		{ "type": Global.actions.ADD, "ingredients": [oil], "container": pan }
	])

	var s6 = Step.new(6, "Let oil heat", [], 1, [
		{ "type": Global.actions.WAIT, "time": 30 }
	])

	var s7 = Step.new(7, "Add chicken to pan", [], 1, [
		{ "type": Global.actions.ADD, "ingredients": [chicken], "container": pan }
	])

	var s8 = Step.new(8, "Season chicken", [], 1, [
		{ "type": Global.actions.ADD, "ingredients": [salt, pepper], "container": pan }
	])

	var s9 = Step.new(9, "Cook chicken", [], 1, [
		{ "type": Global.actions.COOK, "container": pan, "temperature": 3 }
	])

	var s10 = Step.new(10, "Wait for chicken", [], 1, [
		{ "type": Global.actions.WAIT, "time": 180 }
	])

	var s11 = Step.new(11, "Add onion to pan", [], 1, [
		{ "type": Global.actions.ADD, "ingredients": [onion], "container": pan }
	])

	var s12 = Step.new(12, "Add garlic to pan", [], 1, [
		{ "type": Global.actions.ADD, "ingredients": [garlic], "container": pan }
	])

	var s13 = Step.new(13, "Cook aromatics", [], 1, [
		{ "type": Global.actions.COOK, "container": pan, "temperature": 2 }
	])

	var s14 = Step.new(14, "Wait for aromatics", [], 1, [
		{ "type": Global.actions.WAIT, "time": 60 }
	])

	var s15 = Step.new(15, "Add soy sauce", [], 1, [
		{ "type": Global.actions.ADD, "ingredients": [soy], "container": pan }
	])

	var s16 = Step.new(16, "Reduce sauce", [], 1, [
		{ "type": Global.actions.COOK, "container": pan, "temperature": 2 }
	])

	var s17 = Step.new(17, "Wait for reduction", [], 1, [
		{ "type": Global.actions.WAIT, "time": 120 }
	])

	var s18 = Step.new(18, "Add water to pot", [], 2, [
		{ "type": Global.actions.ADD, "ingredients": [water], "container": pot }
	])

	var s19 = Step.new(19, "Boil water", [], 2, [
		{ "type": Global.actions.COOK, "container": pot, "temperature": 4 }
	])

	var s20 = Step.new(20, "Wait for boiling water", [], 2, [
		{ "type": Global.actions.WAIT, "time": 300 }
	])

	var s21 = Step.new(21, "Serve chicken bowl", [], 1, [
		{ "type": Global.actions.SERVE, "ingredients": [chicken], "container": plate }
	])

	s5.dependency = deps([s4])
	s6.dependency = deps([s5])
	s7.dependency = deps([s1, s6])
	s8.dependency = deps([s7])
	s9.dependency = deps([s8])
	s10.dependency = deps([s9])
	s11.dependency = deps([s2, s10])
	s12.dependency = deps([s3, s11])
	s13.dependency = deps([s12])
	s14.dependency = deps([s13])
	s15.dependency = deps([s14])
	s16.dependency = deps([s15])
	s17.dependency = deps([s16])
	s19.dependency = deps([s18])
	s20.dependency = deps([s19])
	s21.dependency = deps([s17, s20])

	return Recipe.new(
		"Garlic Soy Chicken Bowl",
		"Chicken cooked with onion, garlic and soy reduction.",
		null,
		[chicken, onion, garlic, soy, water, oil, salt, pepper],
		[s1, s2, s3, s4, s5, s6, s7, s8, s9, s10, s11, s12, s13, s14, s15, s16, s17, s18, s19, s20, s21]
	)


static func creamy_tomato_soup() -> Recipe:
	var tomato = Ingredient.new(Ingredient.Types.tomato, load("res://Assets/Ingredients/ground_beef.png"), 5, Global.units.UNIT)
	var onion = Ingredient.new(Ingredient.Types.yellow_onion, load("res://Assets/Ingredients/ground_beef.png"), 1, Global.units.UNIT)
	var garlic = Ingredient.new(Ingredient.Types.garlic, load("res://Assets/Ingredients/ground_beef.png"), 3, Global.units.UNIT)
	var butter = Ingredient.new(Ingredient.Types.butter, load("res://Assets/Ingredients/ground_beef.png"), 20, Global.units.GRAM)
	var broth = Ingredient.new(Ingredient.Types.chicken_broth, load("res://Assets/Ingredients/ground_beef.png"), 500, Global.units.ML)
	var milk = Ingredient.new(Ingredient.Types.milk, load("res://Assets/Ingredients/ground_beef.png"), 150, Global.units.ML)
	var salt = Ingredient.new(Ingredient.Types.salt, load("res://Assets/Ingredients/ground_beef.png"), 1, Global.units.TEA)
	var pepper = Ingredient.new(Ingredient.Types.black_pepper, load("res://Assets/Ingredients/ground_beef.png"), 1, Global.units.TEA)
	var thyme = Ingredient.new(Ingredient.Types.thyme, load("res://Assets/Ingredients/ground_beef.png"), 1, Global.units.TEA)
	var parmesan = Ingredient.new(Ingredient.Types.parmesan, load("res://Assets/Ingredients/ground_beef.png"), 20, Global.units.GRAM)

	var pan = ContainerTool.new(Global.containers.PAN)
	var pot = ContainerTool.new(Global.containers.POT)
	var bowl = ContainerTool.new(Global.containers.BOWL)
	var plate = ContainerTool.new(Global.containers.PLATE)

	var s1 = Step.new(1, "Dice onion", [], 1, [
		{ "type": Global.actions.CUT, "ingredients": [onion] }
	])

	var s2 = Step.new(2, "Mince garlic", [], 1, [
		{ "type": Global.actions.CUT, "ingredients": [garlic] }
	])

	var s3 = Step.new(3, "Dice tomato", [], 1, [
		{ "type": Global.actions.CUT, "ingredients": [tomato] }
	])

	var s4 = Step.new(4, "Heat pan", [], 1, [
		{ "type": Global.actions.COOK, "container": pan, "temperature": 2 }
	])

	var s5 = Step.new(5, "Add butter to pan", [], 1, [
		{ "type": Global.actions.ADD, "ingredients": [butter], "container": pan }
	])

	var s6 = Step.new(6, "Melt butter", [], 1, [
		{ "type": Global.actions.WAIT, "time": 30 }
	])

	var s7 = Step.new(7, "Add onion to pan", [], 1, [
		{ "type": Global.actions.ADD, "ingredients": [onion], "container": pan }
	])

	var s8 = Step.new(8, "Add garlic to pan", [], 1, [
		{ "type": Global.actions.ADD, "ingredients": [garlic], "container": pan }
	])

	var s9 = Step.new(9, "Cook onion and garlic", [], 1, [
		{ "type": Global.actions.COOK, "container": pan, "temperature": 2 }
	])

	var s10 = Step.new(10, "Wait for aromatics", [], 1, [
		{ "type": Global.actions.WAIT, "time": 60 }
	])

	var s11 = Step.new(11, "Add tomato to pan", [], 1, [
		{ "type": Global.actions.ADD, "ingredients": [tomato], "container": pan }
	])

	var s12 = Step.new(12, "Cook tomato down", [], 1, [
		{ "type": Global.actions.COOK, "container": pan, "temperature": 2 }
	])

	var s13 = Step.new(13, "Wait for tomato", [], 1, [
		{ "type": Global.actions.WAIT, "time": 180 }
	])

	var s14 = Step.new(14, "Add broth to pot", [], 1, [
		{ "type": Global.actions.ADD, "ingredients": [broth], "container": pot }
	])

	var s15 = Step.new(15, "Transfer base to pot", [], 1, [
		{ "type": Global.actions.ADD, "ingredients": [tomato, onion, garlic], "container": pot }
	])

	var s16 = Step.new(16, "Season soup", [], 1, [
		{ "type": Global.actions.ADD, "ingredients": [salt, pepper, thyme], "container": pot }
	])

	var s17 = Step.new(17, "Simmer soup", [], 1, [
		{ "type": Global.actions.COOK, "container": pot, "temperature": 2 }
	])

	var s18 = Step.new(18, "Wait for soup", [], 1, [
		{ "type": Global.actions.WAIT, "time": 600 }
	])

	var s19 = Step.new(19, "Add milk to soup", [], 1, [
		{ "type": Global.actions.ADD, "ingredients": [milk], "container": pot }
	])

	var s20 = Step.new(20, "Add parmesan to soup", [], 1, [
		{ "type": Global.actions.ADD, "ingredients": [parmesan], "container": pot }
	])

	var s21 = Step.new(21, "Mix soup", [], 1, [
		{ "type": Global.actions.MIX, "ingredients": [tomato, milk, parmesan], "container": pot }
	])

	var s22 = Step.new(22, "Serve soup", [], 1, [
		{ "type": Global.actions.SERVE, "ingredients": [tomato], "container": plate }
	])

	s5.dependency = deps([s4])
	s6.dependency = deps([s5])
	s7.dependency = deps([s1, s6])
	s8.dependency = deps([s2, s7])
	s9.dependency = deps([s8])
	s10.dependency = deps([s9])
	s11.dependency = deps([s3, s10])
	s12.dependency = deps([s11])
	s13.dependency = deps([s12])
	s15.dependency = deps([s13, s14])
	s16.dependency = deps([s15])
	s17.dependency = deps([s16])
	s18.dependency = deps([s17])
	s19.dependency = deps([s18])
	s20.dependency = deps([s19])
	s21.dependency = deps([s20])
	s22.dependency = deps([s21])

	return Recipe.new(
		"Creamy Tomato Soup",
		"Tomato soup finished with milk and parmesan.",
		null,
		[tomato, onion, garlic, butter, broth, milk, salt, pepper, thyme, parmesan],
		[s1, s2, s3, s4, s5, s6, s7, s8, s9, s10, s11, s12, s13, s14, s15, s16, s17, s18, s19, s20, s21, s22]
	)


static func creamy_tomato_egg_pasta() -> Recipe:

	var butter = Ingredient.new(Ingredient.Types.butter, load("res://Assets/Ingredients/butter.png"), 20, Global.units.GRAM)
	var egg = Ingredient.new(Ingredient.Types.egg, load("res://Assets/Ingredients/egg.png"), 2, Global.units.UNIT)
	var milk = Ingredient.new(Ingredient.Types.milk, load("res://Assets/Ingredients/milk.png"), 100, Global.units.ML)
	var parmesan = Ingredient.new(Ingredient.Types.parmesan, load("res://Assets/Ingredients/parmesan.png"), 40, Global.units.GRAM)
	var salt = Ingredient.new(Ingredient.Types.salt, load("res://Assets/Ingredients/salt.png"), 1, Global.units.TEA)
	var spaghetti = Ingredient.new(Ingredient.Types.spaghetti, load("res://Assets/Ingredients/spaghetti.png"), 200, Global.units.GRAM)
	var tomato = Ingredient.new(Ingredient.Types.tomato, load("res://Assets/Ingredients/tomato.png"), 3, Global.units.UNIT)
	var water = Ingredient.new(Ingredient.Types.water, load("res://Assets/Ingredients/water.png"), 1000, Global.units.ML)

	var pan = ContainerTool.new(Global.containers.PAN)
	var pot = ContainerTool.new(Global.containers.POT)
	var bowl = ContainerTool.new(Global.containers.BOWL)
	var plate = ContainerTool.new(Global.containers.PLATE)

	var s1 = Step.new(1, "Dice the tomatoes", [], 2, [
		{ "type": Global.actions.CUT, "ingredients": ([tomato] as Array[Ingredient]), "shape": Global.shapes.DICED }
	])

	var s2 = Step.new(2, "Heat the pan on medium heat", [], 3, [
		{ "type": Global.actions.COOK, "container": pan, "temperature": 2 }
	])

	var s3 = Step.new(3, "Add butter to the pan", [], 1, [
		{ "type": Global.actions.ADD, "ingredients": ([butter] as Array[Ingredient]), "container": pan, "opacity": 0.2, "color": Color("f5e6a3") }
	])

	var s4 = Step.new(4, "Let the butter melt", [], 1, [
		{ "type": Global.actions.WAIT, "time": 3 }
	])

	var s5 = Step.new(5, "Add diced tomatoes to the melted butter", [], 1, [
		{ "type": Global.actions.ADD, "ingredients": ([tomato] as Array[Ingredient]), "container": pan, "opacity": 0.6, "color": Color("c94a2f") }
	])

	var s7 = Step.new(7, "Let the tomato sauce simmer", [], 1, [
		{ "type": Global.actions.WAIT, "time": 20 }
	])

	var s8 = Step.new(8, "Add egg, milk and parmesan to the bowl", [], 1, [
		{ "type": Global.actions.ADD, "ingredients": ([egg, milk, parmesan] as Array[Ingredient]), "container": bowl, "opacity": 0.7, "color": Color("f2e8c9") }
	])

	var s9 = Step.new(9, "Mix the creamy base", [], 1, [
		{ "type": Global.actions.MIX, "container": bowl }
	])

	var s10 = Step.new(10, "Add salt to the mixture", [], 1, [
		{ "type": Global.actions.ADD, "ingredients": ([salt] as Array[Ingredient]), "container": bowl, "opacity": 0.75, "color": Color("efe2b8") }
	])

	var s11 = Step.new(11, "Pour water into the pot", [], 4, [
		{ "type": Global.actions.ADD, "ingredients": ([water] as Array[Ingredient]), "container": pot, "opacity": 0.8, "color": Color("b7d7e8") }
	])

	var s12 = Step.new(12, "Bring the water to a boil", [], 4, [
		{ "type": Global.actions.COOK, "container": pot, "temperature": 4 }
	])

	var s13 = Step.new(13, "Wait for the water to boil", [], 2, [
		{ "type": Global.actions.WAIT, "time": 3 }
	])

	var s14 = Step.new(14, "Add spaghetti to the boiling water", [], 1, [
		{ "type": Global.actions.ADD, "ingredients": ([spaghetti] as Array[Ingredient]), "container": pot, "opacity": 0.85, "color": Color("e8d8a8") }
	])

	var s15 = Step.new(15, "Cook the pasta", [], 1, [
		{ "type": Global.actions.WAIT, "time": 40 }
	])

	var s16 = Step.new(16, "Combine pasta, sauce and egg mixture", [], 1, [
		{ "type": Global.actions.ADD, "ingredients": ([spaghetti, tomato, egg] as Array[Ingredient]), "container": pan, "opacity": 0.9, "color": Color("d87c3a") }
	])

	var s17 = Step.new(17, "Mix everything into a creamy pasta", [], 1, [
		{ "type": Global.actions.MIX, "container": pan }
	])

	var s18 = Step.new(18, "Serve the pasta on a plate", [], 1, [
		{ "type": Global.actions.SERVE, "ingredients": ([spaghetti] as Array[Ingredient]), "container": plate }
	])

	# Dependencies
	s3.dependency = deps([s2])
	s4.dependency = deps([s3])
	s5.dependency = deps([s1, s4])
	s7.dependency = deps([s5])

	s9.dependency = deps([s8])
	s10.dependency = deps([s9])

	s12.dependency = deps([s11])
	s13.dependency = deps([s12])
	s14.dependency = deps([s13])
	s15.dependency = deps([s14])

	s16.dependency = deps([s7, s15, s10])
	s17.dependency = deps([s16])
	s18.dependency = deps([s17])

	return Recipe.new(
		"Creamy Tomato Egg Pasta",
		"Rich tomato pasta with egg and parmesan.",
		load("res://Assets/UI/Thumbnails/bolognese_spaghetti.png"),
		[butter, egg, milk, parmesan, salt, spaghetti, tomato, water],
		[s1,s2,s3,s4,s5,s7,s8,s9,s10,s11,s12,s13,s14,s15,s16,s17,s18]
	)
	

static func deps(steps: Array) -> Array[Step]:
	var result: Array[Step] = []
	for s in steps:
		result.append(s)
	return result
