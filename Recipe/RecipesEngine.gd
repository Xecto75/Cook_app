extends Node
class_name recipe_engine

static func start(recipe: Recipe, cooking: Control):
	for step in recipe.steps:
		if step.dependency.size() == 0:
			step.state = Global.states.READY
		else:
			step.state = Global.states.NOT_READY

	var first_step = get_next_step(recipe, cooking)
	
static func get_next_step(recipe: Recipe, cooking: Control):

	var available_steps = []

	# 1. filter available
	for step in recipe.steps:
		if step.id == 15:
			print("state of wait for pasta : " + str(step.state))

		# skip WAIT en cours
		if step.state == Global.states.IN_PROGRESS and step.actions[0]["type"] == Global.actions.WAIT:
			continue

		if step.state == Global.states.READY or step.state == Global.states.IN_PROGRESS:
			available_steps.append(step)

	# -------------------
	# NORMAL FLOW
	# -------------------
	if available_steps.size() > 0:

		if recipe.last_completed_step != null:
			for step in available_steps:
				if recipe.last_completed_step in step.dependency:
					var all_done = true
					
					for dep in step.dependency:
						if dep.state != Global.states.DONE:
							all_done = false
							break

					if all_done:
						return step

		var best = available_steps[0]
		for step in available_steps:
			if step.priority > best.priority:
				best = step

		return best

	# -------------------
	# 🔥 FALLBACK → timers en cours
	# -------------------

	if cooking == null:
		return null

	var best_timer = null
	var best_remaining = INF
	var now = Time.get_unix_time_from_system()

	for t in cooking.active_timers:
		var remaining = t.end_time - now
		if remaining < best_remaining:
			best_remaining = remaining
			best_timer = t

	if best_timer != null:
		return best_timer.step

	return null
