extends Node


enum states {
	NOT_READY,
	READY,
	IN_PROGRESS,
	DONE
}

enum actions {
	SHOW,
	CUT,
	ADD,
	WAIT,
	COOK,
	SERVE,
	STOP,
	MIX
	
}
enum AnimationMode {
	ONE_SHOT,
	LOOP
}

enum containers {
	PAN,
	POT,
	OVEN,
	BOWL,
	MIX,
	PLATE
}

enum shapes {
	ORIGINAL,
	JULIENNE,
	DICED,
	MINCED,
	PASTE
}

enum units {
	UNIT,
	GRAM,
	ML,
	TEA,
	TABLE,
	CUP
}

enum mix_shape {
	LIQUID,
	PASTA,
	CHUNKS
}

enum tools {
	KNIFE,
	SPATULA,
	WHIP,
	SPOON,
	GRATTER
}

var Temperatures = ["Off", "Low", "Medium Low", "Medium", "Medium Hight", "High"]
