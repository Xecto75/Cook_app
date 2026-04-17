extends Control

var history: Array = []
var current_index := -1

var recipe: Recipe
@onready var confirm = $Panel
@onready var body = $VBox/Body
@onready var instruction = $VBox/Header/Label

@onready var controller = $VBox/Body/AnimationScene
@onready var timerContain = $VBox/Body/HBox

var finished_timers := []
var active_timers := []
var current_step_id = null
var interrupted_step_id = null
var is_navigating_history = false

var is_blocked = false

func _ready() -> void:
	controller.cooking = self
	confirm.visible = false
	
	recipe_engine.start(recipe, self)

	var first = recipe_engine.get_next_step(recipe, self)

	if first == null:
		return

	history.append(first)
	current_index = 0

	# 🔥 IMPORTANT
	play_step(first)
		
func _process(delta):
	var now = Time.get_unix_time_from_system()

	for t in active_timers:
		var remaining = max(t.end_time - now, 0)
		var display_time = floor(remaining)
		
		if display_time <= 0:
			controller.timeControl.visible = false

		if t.ui != null and is_instance_valid(t.ui):
			t.ui.update_time(display_time, t.duration)

		var current = history[current_index]
		if current == t.step:
			controller.timer.max_value = t.duration
			controller.timer.value = display_time

		if display_time <= 0 and not t.has("done"):
			t.done = true
			if t.step.id == 15 : print("SET TO DONE               +++++++++1+++++")
			t.step.state = Global.states.DONE
			recipe.last_completed_step = t.step
			finished_timers.append(t)

			if t.ui != null and is_instance_valid(t.ui):
				t.ui.queue_free()
			print("erase a timer")
			active_timers.erase(t)

			if current == t.step:
				set_blocked(false)

			if t.blocking and current == t.step:
				_on_next_button_pressed()
				return
				
func play_step(step):
	rebuild_state_until(current_index)

	controller.tempInd.visible = false
	controller.timeControl.visible = false
	controller.clear_visuals()

	instruction.text = step.description
	recipe.run_step(step)

	refresh_block_state()
	
func reset_state():
	for step in recipe.steps:
		if step.dependency.size() == 0:
			step.state = Global.states.READY
		else:
			step.state = Global.states.NOT_READY

	recipe.last_completed_step = null

	for step in recipe.steps:
		for action in step.actions:
			if action.has("container"):
				action.container.ingredients.clear()
				action.container.temperature = 0


func rebuild_state_until(index):
	controller.animations_enabled = false

	reset_state()

	# 🔥 rejoue logique jusqu’au step précédent
	for i in range(index):
		var step = history[i]
		var t = get_timer_for_step(step)

		if step.actions[0]["type"] == Global.actions.WAIT:
			if t != null and not t.has("done"):
				step.state = Global.states.IN_PROGRESS
			else:
				step.state = Global.states.DONE
				recipe.last_completed_step = step
		else:
			step.state = Global.states.DONE
			recipe.last_completed_step = step

		step.activate()

	# 🔥 recalcul des READY (CRITIQUE)
	for step in recipe.steps:
		if step.state == Global.states.NOT_READY:
			var all_done = true
			for dep in step.dependency:
				if dep.state != Global.states.DONE:
					all_done = false
					break
			if all_done:
				step.state = Global.states.READY

	controller.animations_enabled = true

#Go to next or previous step
func _on_prev_button_pressed():
	if current_index <= 0:
		return

	current_index -= 1
	is_navigating_history = true

	play_step(history[current_index])
	
func refresh_block_state():
	var current = history[current_index]
	var timer_data = get_timer_for_step(current)

	if timer_data == null:
		set_blocked(false)
		return

	var remaining = max(timer_data.end_time - Time.get_unix_time_from_system(), 0)

	if timer_data.blocking and remaining > 0:
		set_blocked(true)
	else:
		set_blocked(false)
	
func _on_next_button_pressed():
	# 🔥 BLOQUÉ → RIEN FAIRE
	if is_blocked:
		return

	# 🔥 NAVIGATION DANS HISTORY
	if is_navigating_history:
		if current_index < history.size() - 1:
			current_index += 1
			play_step(history[current_index])
			return
		else:
			# 🔥 fin history → retour flow normal
			is_navigating_history = false

			# 🔥 RECRÉER LES UI TIMERS (IMPORTANT)
			for t in active_timers:
				if t.ui == null:
					var ui = preload("res://ComponentsScripts/Classes/timer.tscn").instantiate()

					ui.setup(t.step.dependency[0].actions[0].container)
					ui.pressed.connect(_on_timer_clicked.bind(t))

					timerContain.add_child(ui)
					t.ui = ui

	# 🔥 spawn UI timers (normal flow)
	for t in active_timers:
		if t.ui == null:
			var ui = preload("res://ComponentsScripts/Classes/timer.tscn").instantiate()

			ui.setup(t.step.dependency[0].actions[0].container)
			ui.pressed.connect(_on_timer_clicked.bind(t))

			timerContain.add_child(ui)
			t.ui = ui

	# -------------------
	# CHECK TIMERS FINIS
	# -------------------
	if finished_timers.size() > 0:
		var t = finished_timers.pop_front()
		active_timers.erase(t)

		if t.ui != null and is_instance_valid(t.ui):
			t.ui.queue_free()

		history.append(t.step)
		current_index = history.size() - 1

		advance_step()
		return

	# -------------------
	# FLOW NORMAL
	# -------------------
	advance_step()


func _on_back_pressed() -> void:
	print("Go back to recipe")
	confirm.visible = true
	get_tree().paused = true
	

func _on_cancel_button_pressed() -> void:
	confirm.visible = false
	get_tree().paused = false


func _on_confirm_button_pressed() -> void:
	var packed = preload("res://UIScenes/Recipe.tscn")
	print(packed)

	var scene = packed.instantiate()
	print(scene)

	if scene == null:
		push_error("Failed to instantiate Recipe.tscn")
		return

	# 🔥 IMPORTANT : ajouter AVANT setup
	get_tree().root.add_child(scene)

	print(recipe)
	print(scene)
	print(scene.get_script())

	# 🔥 maintenant safe
	scene.setup(recipe)
	scene.recipe = recipe

	get_tree().current_scene.queue_free()
	get_tree().current_scene = scene
	get_tree().paused = false
	
func start_wait_timer(step, duration):
	var t = {}

	t.step = step
	t.duration = duration
	t.end_time = Time.get_unix_time_from_system() + duration
	t.ui = null
	t.blocking = duration <= 10

	active_timers.append(t)
	
func advance_step():
	# -------------------
	# STEP COURANT → DONE
	# -------------------
	var current = history[current_index]
	var t = get_timer_for_step(current)
	
	if current.actions[0].type == Global.actions.WAIT:
		if t != null and not t.has("done"):
			print("set to in progress'")
			current.state = Global.states.IN_PROGRESS
		else:
			if current.id == 15 : print("SET TO DONE               ++++++3+++++++")
			current.state = Global.states.DONE
			recipe.last_completed_step = current
	else:
		if current.id == 15 : print("SET TO DONE               +++++++4+++++++")
		current.state = Global.states.DONE
		recipe.last_completed_step = current

	# -------------------
	# UPDATE STATES
	# -------------------
	for step in recipe.steps:
		if step.state == Global.states.NOT_READY:
			var all_done = true
			for dep in step.dependency:
				if dep.state != Global.states.DONE:
					all_done = false
					break
			if all_done:
				step.state = Global.states.READY

	# -------------------
	# GET NEXT STEP
	# -------------------
	var next = recipe_engine.get_next_step(recipe, self)

	if next == null:
		return

	history.append(next)
	current_index = history.size() - 1

	play_step(next)
	
func _on_timer_clicked(t):
	print("clicked")

	# 🔥 NE PAS MODIFIER HISTORY
	var remaining = max(t.end_time - Time.get_unix_time_from_system(), 0)

	if t.blocking and remaining > 0:
		set_blocked(true)
	else:
		set_blocked(false)

	play_step(t.step)
	
func get_timer_for_step(step):
	for t in active_timers:
		if t.step == step:
			return t
	return null
	
func set_blocked(value: bool):
	is_blocked = value
	$VBox/Control/HBox/NextButton.disabled = value
