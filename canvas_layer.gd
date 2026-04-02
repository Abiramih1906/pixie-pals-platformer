extends Node

# Variable to store the player's gold count
var gold_count: int = 0

# Called when the node is added to the scene
func _ready():
	# Initialize the gold display at the start
	update_gold_display()

# Function to add gold
func add_gold(amount: int):
	gold_count += amount
	update_gold_display()

# Function to update the gold count display
func update_gold_display():
	# Assuming you have a Label node called GoldLabel to display gold
	var gold_label = $GoldLabel  # Adjust this path to match your Label node
	gold_label.text = "Gold: " + str(gold_count)
