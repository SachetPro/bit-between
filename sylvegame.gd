extends Node2D

@export var id: int = 0
var resting_value: float
var current_value: float
var previous_value: float
var volatility: float = 6.0
var money: float = 200.0
var henb: int = 0

@onready var window = $popup
@onready var popup = $popup/popuptext
@onready var current_value_label = $brawser/face/current
@onready var resting_value_label = $brawser/face/rest
@onready var henbane = $brawser/"莨菪"
@onready var datura = $brawser/"曼陀罗(dat)"
@onready var iowa = $brawser/"淫羊藿(iowa)"
@onready var bar_container = $brawser/face/barcontain
@onready var nexttick = $brawser/face/nexttick
@onready var timer = $Timer
@onready var have = $brawser/face/money
@onready var henbamount = $brawser/face/henbamount
var max_points = 100
var points = []
var line_segments = []
var bars = []
var ind = 0
var ind1 = 0

func _ready():
	window.visible = false
	resting_value = 10 * (id + 1)
	current_value = resting_value
	previous_value = current_value
	
	update_labels()
	update_chart()

func time_left():
	var time_left = timer.time_left
	var second = int(time_left)
	return [second]

func _process(delta: float) -> void:
	nexttick.text = "下次签到： %02d" % time_left()
	have.text = "结存： %2.2f" % money
	henbamount.text = "莨菪： %d" % henb

func update_chart():
	var x_pos = henbane.position.x + (points.size() * 10)
	var y_pos = henbane.position.y + (-current_value * 5) + (henbane.size.y / 2.5)  

	points.append(Vector2(x_pos, y_pos))
	
	# Shift all points to the left if the line reaches the right edge of the ColorRect
	if points.size() > 1 && points[-1].x > henbane.position.x + henbane.size.x:
		for i in range(points.size()):
			points[i].x -= 10  # Shift points to the left
		
		# Remove points that have moved off the left edge of the ColorRect
		while points.size() > 0 && points[0].x < henbane.position.x:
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
			segment.default_color = Color.CORNFLOWER_BLUE  # Rising (CORNFLOWER_BLUE)
		else:
			segment.default_color = Color.ORANGE_RED  # Falling (red)
		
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
	bar.color = Color.CORNFLOWER_BLUE if value_change > 0 else Color.ORANGE_RED  # Color based on value change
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
	current_value_label.text = "当前值： %.2f" % current_value
	resting_value_label.text = "Resting Value： %.2f" % resting_value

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


func _on_buy_pressed() -> void:
	if current_value <= money:
		henb += 1
		money -= current_value

func _on_sell_pressed() -> void:
	if henb > 0:
		henb -= 1
		money += current_value
	else:
		pass

func _on_line_edit_text_submitted(new_text: String) -> void:
	ind = 1
	if ind == 1:
		popup.text = "请24小时后再试一次"

func _on_button_pressed() -> void:
	window.visible = true

func _on_button_2_pressed() -> void:
	window.visible = true

func _on_exit_pressed() -> void:
	window.visible = false
