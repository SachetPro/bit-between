extends Node2D

@export var id: int = 0
var resting_value: float
var current_value: float
var previous_value: float
var volatility: float = 3.0

@onready var current_value_label = $CurrentValueLabel
@onready var resting_value_label = $RestingValueLabel
@onready var color_rect = $StockChart  
@onready var bar_container = $BarContainer  
var max_points = 100
var points = []
var line_segments = []  
var bars = []  

func _ready():
	resting_value = 10 * (id + 1)
	current_value = resting_value
	previous_value = current_value
	
	update_labels()
	update_chart()

func update_chart():
	var x_pos = color_rect.position.x + (points.size() * 10)
	var y_pos = color_rect.position.y + (-current_value * 5) + (color_rect.size.y / 2.5)  

	points.append(Vector2(x_pos, y_pos))
	
	# Shift all points to the left if the line reaches the right edge of the ColorRect
	if points.size() > 1 && points[-1].x > color_rect.position.x + color_rect.size.x:
		for i in range(points.size()):
			points[i].x -= 10  # Shift points to the left
		
		# Remove points that have moved off the left edge of the ColorRect
		while points.size() > 0 && points[0].x < color_rect.position.x:
			points.pop_front()
			if line_segments.size() > 0:
				line_segments[0].queue_free()
				line_segments.pop_front()
	
	# Clear all existing line segments and redraw them
	for segment in line_segments:
		segment.queue_free()
	line_segments.clear()
	
	# Add new line segments for all remaining points
	for i in range(1, points.size()):
		var segment = Line2D.new()
		segment.width = 2.0
		segment.add_point(points[i - 1])  # Previous point
		segment.add_point(points[i])      # Current point
		
		# Determine the color based on whether the line is going up or down
		if points[i].y < points[i - 1].y:
			segment.default_color = Color.GREEN  # Rising (green)
		else:
			segment.default_color = Color.RED  # Falling (red)
		
		add_child(segment)
		line_segments.append(segment)
	
	# Update the bar chart
	update_bar_chart()
	
	# Update previous_value for next comparison
	previous_value = current_value

func update_bar_chart():
	# Calculate the bar height and direction
	var value_change = current_value - previous_value
	var bar_height = abs(value_change) * 5  # Scale the height for visibility
	var bar_y = bar_container.size.y * 0.75  # Position lower in the BarContainer

	# If the value increased, the bar should face upward
	if value_change > 0:
		bar_y -= bar_height  # Move the bar upward

	# Add a new bar for the current value change
	var bar = ColorRect.new()
	bar.size = Vector2(8, bar_height)  # Bar width and height
	bar.position = Vector2(bars.size() * 10, bar_y)  # Position relative to the BarContainer
	bar.color = Color.GREEN if value_change > 0 else Color.RED  # Color based on value change
	bar_container.add_child(bar)
	bars.append(bar)
	
	# Shift all bars to the left if the bar chart reaches the right edge of the BarContainer
	if bars.size() > 1 && bars[-1].position.x > bar_container.size.x:
		for i in range(bars.size()):
			bars[i].position.x -= 10  # Shift bars to the left
		
		# Remove bars that have moved off the left edge of the BarContainer
		while bars.size() > 0 && bars[0].position.x < 0:
			bars[0].queue_free()
			bars.pop_front()


func update_labels():
	current_value_label.text = "Current Value: %.2f" % current_value
	resting_value_label.text = "Resting Value: %.2f" % resting_value

func on_enemy_defeat():
	# Store the previous value for comparison
	previous_value = current_value
	
	# Move toward resting value
	current_value += (resting_value - current_value) * 0.1
	
	# Apply base fluctuation
	current_value += 3 * pow(randf_range(-1, 1), 3)
	
	# Apply additional fluctuations
	var chance = randf()
	if chance < 0.15:
		current_value += randf_range(-0.5, 0.5)
	elif chance < 0.18:
		current_value += randf_range(-15, 15)
	elif chance < 0.28:
		current_value += randf_range(-5, 5)
	
	# Set minimum value if < 1
	if current_value < 1:
		current_value = 1 + randf()
	
	# Set recovery if it's too low
	if abs(current_value - resting_value) > 0.5 * resting_value:
		volatility = 1.5
	else:
		volatility = 3.0
	
	update_chart()
	update_labels()

func _on_enemy_defeat() -> void:
	for i in range(3):
		on_enemy_defeat()
