extends Camera2D

var inten := 0.0
var acttime := 0.0
var shakalakadecay := 5.0
var shakatime := 0.0
var shakatimespeed := 20.0
var noise = FastNoiseLite.new()

func _physics_process(delta: float) -> void:
	if acttime > 0:
		shakatime += delta * shakatimespeed
		acttime -= delta
		
		offset = Vector2(
			noise.get_noise_2d(shakatime, 0) * inten,
			noise.get_noise_2d(0, shakatime) * inten
		)
		inten = max(inten - shakalakadecay * delta, 0)
	else:
		offset = lerp(offset, Vector2.ZERO, 10.5 * delta)

func screen_shake(intens: int, time: int):
	randomize()
	noise.seed = randi()
	noise.frequency = 2.0
	inten = intens
	acttime = time
	shakatime = 0.0
