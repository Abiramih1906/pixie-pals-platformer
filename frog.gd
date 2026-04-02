extends Area2D

# Variable to track if the frog is already dead
var is_dead = false

# Called when the node is added to the scene
func _ready():
	# Ensure the correct node name is used
	if $AnimatedSprite2D:
		$AnimatedSprite2D.play("idle")
	else:
		print("Error: AnimatedSprite2D not found.")
	
	# Connect the body_entered and body_exited signals using Callable for proper signal connection
	connect("body_entered", Callable(self, "_on_body_entered"))
	connect("body_exited", Callable(self, "_on_body_exited"))

# Function to handle player collision
func _on_body_entered(body):
	if body.is_in_group("player") and not is_dead:  # Check if the colliding body is the player
		print("Player collided with frog.")  # Debugging message
		die()

# Function to handle when the player exits the frog's area
func _on_body_exited(body):
	if body.is_in_group("player") and not is_dead:  # Check if it's the player exiting
		print("Player exited frog area.")  # Debugging message
		$AnimatedSprite2D.play("idle")  # Return to idle animation

# Function to handle the frog's death
func die():
	if is_dead:
		return  # Make sure the frog doesn't die multiple times
	is_dead = true
	print("Frog is dying.")  # Debugging message
	$AnimatedSprite2D.play("death")  # Play the death animation
	await $AnimatedSprite2D.finished  # Wait for the death animation to finish
	queue_free()  # Remove the frog from the scene
