extends ColorRect

# Define our height boundaries
const MIN_LOW: float = 65.0
const MAX_LOW: float = 300.0

const MIN_HIGH: float = 300.0
const MAX_HIGH: float = 650.0

var slide_duration: float = 15
var is_moving_up: bool = true

func _ready():
	# Start the endless loop
	start_next_slide()

func start_next_slide():
	var target_height: float
	
	if is_moving_up:
		# Pick a random top height between 300 and 650
		target_height = randf_range(MIN_HIGH, MAX_HIGH)
	else:
		# Pick a random bottom height between 65 and 300
		target_height = randf_range(MIN_LOW, MAX_LOW)
	
	# Toggle the direction for the next turn
	is_moving_up = !is_moving_up
	
	# Create the tween
	var tween = create_tween()
	tween.tween_property(self, "size:y", target_height, slide_duration)\
		.set_trans(Tween.TRANS_CUBIC)\
		.set_ease(Tween.EASE_IN_OUT)
	
	# CRITICAL: This tells the tween to call this same function again 
	# as soon as the current slide animation finishes.
	tween.finished.connect(start_next_slide)
