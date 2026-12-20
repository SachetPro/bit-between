extends Node2D

@onready var hd1 = $"Harmonic drive/Flexible circular spline"
@onready var hd2 = $"Harmonic drive/Limit ring"
@onready var hd3 = $"Harmonic drive/Flexspline"
@onready var hd4 = $"Harmonic drive/Wavegenerator"
@onready var pg1 = $"Planetary gear/Internal gear"
@onready var pg2 = $"Planetary gear/Carrier"
@onready var pg3 = $"Planetary gear/Sun gear"
@onready var pg4 = $"Planetary gear/Planet gL"
@onready var pg5 = $"Planetary gear/Planet gR"
@onready var pg6 = $"Planetary gear/PlanergB"
@onready var c1 = $Cycloidal/Drive
@onready var c2 = $Cycloidal/Encoder
@onready var c3 = $"Cycloidal/Frameless torque motor"
@onready var c4 = $Cycloidal/Case
@onready var c5 = $"Cycloidal/Harmonic reducer w integr torque sensor"
@onready var qdd1 = $"QDD leg/Knee motor"
@onready var qdd2 = $"QDD leg/Hip motor"
@onready var qdd3 = $"QDD leg/Thigh"
@onready var qdd4 = $"QDD leg/Knee joint"
@onready var qdd5 = $"QDD leg/Shank"
@onready var ddl1 = $"Direct drive linear/Electronics"
@onready var ddl2 = $"Direct drive linear/Stator"
@onready var ddl3 = $"Direct drive linear/Magnets"
@onready var ddl4 = $"Direct drive linear/Slider"

@onready var hd = $"Harmonic drive"
@onready var pg = $"Planetary gear"
@onready var c = $Cycloidal
@onready var qdd = $"QDD leg"
@onready var ddl = $"Direct drive linear"
@onready var do = $DO
@onready var sc = $Score
var made := true
var score = 0

var ind = 0

func _ready() -> void:
	sc.text = str(score)
	randomize()

func _process(delta: float) -> void:
	check()
	var type = randf()
	if made == true:
		if type <= 0.2:
			hd.visible = true
		elif type > 0.2 and type <= 0.4:
			pg.visible = true
		elif type > 0.4 and type <= 0.6:
			c.visible = true
		elif type > 0.6 and type <= 0.8:
			qdd.visible = true
		else:
			ddl.visible = true

func check():
	if hd.visible == true:
		made = false
		if ind == 0:
			do.text = str("UP")
		if Input.is_action_just_pressed("up") and ind == 0:
			add()
			do.text = str("DOWN")
			hd1.visible = true
			ind += 1
			return
		if Input.is_action_just_pressed("down") and ind == 1:
			add()
			do.text = str("LEFT")
			hd2.visible = true
			ind += 1
			return
		if Input.is_action_just_pressed("left") and ind == 2:
			add()
			do.text = str("UP")
			hd3.visible = true
			ind += 1
			return
		if Input.is_action_just_pressed("up") and ind == 3:
			add()
			do.text = str("DOWN+UP")
			hd4.visible = true
			ind += 1
			return
		if Input.is_action_pressed("down") and Input.is_action_pressed("up") and ind == 4:
			adhd()
			add()
			made = true
		elif Input.is_action_just_pressed("down") and ind in [0, 2, 3]:
			remove()
		elif Input.is_action_just_pressed("up") and ind in [1, 2]:
			remove()
		elif Input.is_action_just_pressed("right") and ind in [0, 1, 2, 3, 4]:
			remove()
		elif Input.is_action_just_pressed("left") and ind in [0, 1, 3, 4]:
			remove()
	if pg.visible == true:
		made = false
		if ind == 0:
			do.text = str("DOWN")
		if Input.is_action_just_pressed("down") and ind == 0:
			add()
			do.text = str("UP")
			pg1.visible = true
			ind += 1
			return
		if Input.is_action_just_pressed("up") and ind == 1:
			add()
			do.text = str("DOWN")
			pg2.visible = true
			ind += 1
			return
		if Input.is_action_just_pressed("down") and ind == 2:
			add()
			do.text = str("RIGHT")
			pg3.visible = true
			ind += 1
			return
		if Input.is_action_just_pressed("right") and ind == 3:
			add()
			do.text = str("LEFT")
			pg4.visible = true
			ind += 1
			return
		if Input.is_action_just_pressed("left") and ind == 4:
			add()
			do.text = str("UP")
			pg5.visible = true
			ind += 1
			return
		if Input.is_action_just_pressed("up") and ind == 5:
			add()
			do.text = str("DOWN+UP")
			pg6.visible = true
			ind += 1
			return
		if Input.is_action_pressed("down") and Input.is_action_pressed("up") and ind == 6:
			adhd()
			add()
			made = true
		elif Input.is_action_just_pressed("down") and ind in [1, 3, 4, 5]:
			remove()
		elif Input.is_action_just_pressed("up") and ind in [0, 2, 3, 4]:
			remove()
		elif Input.is_action_just_pressed("right") and ind in [0, 1, 2, 4, 5, 6]:
			remove()
		elif Input.is_action_just_pressed("left") and ind in [0, 1, 2, 3, 5, 6]:
			remove()
	if c.visible == true:
		made = false
		if ind == 0:
			do.text = str("LEFT")
		if Input.is_action_just_pressed("left") and ind == 0:
			add()
			do.text = str("UP")
			c1.visible = true
			ind += 1
			return
		if Input.is_action_just_pressed("up") and ind == 1:
			add()
			do.text = str("DOWN")
			c2.visible = true
			ind += 1
			return
		if Input.is_action_just_pressed("down") and ind == 2:
			add()
			do.text = str("UP")
			c3.visible = true
			ind += 1
			return
		if Input.is_action_just_pressed("up") and ind == 3:
			add()
			do.text = str("RIGHT")
			c4.visible = true
			ind += 1
			return
		if Input.is_action_just_pressed("right") and ind == 4:
			add()
			do.text = str("DOWN+UP")
			c5.visible = true
			ind += 1
			return
		if Input.is_action_pressed("down") and Input.is_action_pressed("up") and ind == 5:
			adhd()
			add()
			made = true
		elif Input.is_action_just_pressed("down") and ind in [0, 1, 3, 4]:
			remove()
		elif Input.is_action_just_pressed("up") and ind in [0, 2, 4]:
			remove()
		elif Input.is_action_just_pressed("right") and ind in [1, 2, 3, 5]:
			remove()
		elif Input.is_action_just_pressed("left") and ind in [1, 2, 3, 4, 5]:
			remove()
	if qdd.visible == true:
		made = false
		if ind == 0:
			do.text = str("RIGHT")
		if Input.is_action_just_pressed("right") and ind == 0:
			add()
			do.text = str("DOWN")
			qdd1.visible = true
			ind += 1
			return
		if Input.is_action_just_pressed("down") and ind == 1:
			add()
			do.text = str("UP")
			qdd2.visible = true
			ind += 1
			return
		if Input.is_action_just_pressed("up") and ind == 2:
			add()
			do.text = str("DOWN")
			qdd3.visible = true
			ind += 1
			return
		if Input.is_action_just_pressed("down") and ind == 3:
			add()
			do.text = str("LEFT")
			qdd4.visible = true
			ind += 1
			return
		if Input.is_action_just_pressed("left") and ind == 4:
			add()
			do.text = str("DOWN+UP")
			qdd5.visible = true
			ind += 1
			return
		if Input.is_action_pressed("down") and Input.is_action_pressed("up") and ind == 5:
			adhd()
			add()
			made = true
		elif Input.is_action_just_pressed("down") and ind in [0, 2, 4]:
			remove()
		elif Input.is_action_just_pressed("up") and ind in [0, 1, 3, 4]:
			remove()
		elif Input.is_action_just_pressed("right") and ind in [1, 2, 3, 4, 5]:
			remove()
		elif Input.is_action_just_pressed("left") and ind in [0, 1, 2, 3, 5]:
			remove()
	if ddl.visible == true:
		made = false
		if ind == 0:
			do.text = str("UP")
		if Input.is_action_just_pressed("up") and ind == 0:
			add()
			do.text = str("RIGHT")
			ddl1.visible = true
			ind += 1
			return
		if Input.is_action_just_pressed("right") and ind == 1:
			add()
			do.text = str("DOWN")
			ddl2.visible = true
			ind += 1
			return
		if Input.is_action_just_pressed("down") and ind == 2:
			add()
			do.text = str("UP")
			ddl3.visible = true
			ind += 1
			return
		if Input.is_action_just_pressed("up") and ind == 3:
			add()
			do.text = str("DOWN+UP")
			ddl4.visible = true
			ind += 1
			return
		if Input.is_action_pressed("down") and Input.is_action_pressed("up") and ind == 4:
			adhd()
			add()
			made = true
		elif Input.is_action_just_pressed("down") and ind in [0, 1, 3]:
			remove()
		elif Input.is_action_just_pressed("up") and ind in [1, 2]:
			remove()
		elif Input.is_action_just_pressed("right") and ind in [0, 2, 3, 4]:
			remove()
		elif Input.is_action_just_pressed("left") and ind in [0, 1, 2, 3, 4]:
			remove()

func add():
	score += 10
	sc.text = str(score)

func remove():
	score -= 10
	sc.text = str(score)

func adhd():
	ind = 0
	made = true
	for n in [hd1, hd2, hd3, hd4, hd, pg1, pg2, pg3, pg4, pg5, pg6, pg, c1, c2, c3, c4, c5, c5, c, qdd1, qdd2, qdd3, qdd4, qdd5, qdd, ddl1, ddl2, ddl3, ddl4, ddl]:
		n.visible = false 
