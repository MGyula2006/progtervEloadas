extends Node2D

var values: Array = []
var comparisons = 0
var swaps = 0
var passes = 0
var active = -1
var sorted_count = 0
var swapping = false
var running = false
var delay = 0.15

func _ready():
	$Size.add_item("8", 8)
	$Size.add_item("50", 50)
	$Size.add_item("200", 200)
	$Size.add_item("500", 500)
	$Order.add_item("Véletlen")
	$Order.add_item("Rendezett")
	$Order.add_item("Fordított")
	$Speed.add_item("Lassú")
	$Speed.add_item("Gyors")
	$Speed.add_item("Mérés (animáció nélkül)")
	_on_reset_pressed()

# Input: integer array; animate: enable visual delays.
# Output: sorted copy; original input is unchanged.
# Side effects: updates comparisons, swaps, passes and visualization.
# Call with await; do not call concurrently.
func bubble_sort(input: Array, animate: bool) -> Array:
	values = input.duplicate()
	comparisons = 0
	swaps = 0
	passes = 0
	sorted_count = 0
	var n = values.size()
	for i in range(n - 1):
		var swapped = false
		passes += 1
		for j in range(n - 1 - i):
			comparisons += 1
			active = j
			swapping = false
			if animate and (delay > 0 or comparisons % 100 == 0):
				refresh()
				await get_tree().create_timer(delay).timeout
			if values[j] > values[j + 1]:
				swapping = true
				if animate and delay > 0:
					refresh()
					await get_tree().create_timer(delay).timeout
				var temp = values[j]
				values[j] = values[j + 1]
				values[j + 1] = temp
				swaps += 1
				swapped = true
		sorted_count = i + 1
		if not swapped:
			break
	active = -1
	sorted_count = n
	return values.duplicate()

func refresh():
	$Stats.text = "Összehasonlítás: %d    Csere: %d    Bejárás: %d" % [comparisons, swaps, passes]
	queue_redraw()

func _on_reset_pressed():
	if running:
		return
	values = []
	for i in range($Size.get_selected_id()):
		values.append(i + 1)
	if $Order.selected == 0:
		values.shuffle()
	elif $Order.selected == 2:
		values.reverse()
	comparisons = 0
	swaps = 0
	passes = 0
	active = -1
	sorted_count = 0
	$Input.text = "Bemenet: " + str(values)
	$Output.text = "Kimenet: –"
	$Status.text = "Indításra kész."
	refresh()

func _on_start_pressed():
	if running:
		return
	running = true
	for control in [$Start, $Reset, $Size, $Order, $Speed]:
		control.disabled = true
	var input = values.duplicate()
	$Input.text = "Bemenet: " + str(input)
	$Output.text = "Kimenet: –"
	$Status.text = "Rendezés folyamatban..."
	delay = 0.15 if $Speed.selected == 0 else 0.0
	var animate = $Speed.selected != 2
	var start_time = Time.get_ticks_usec()
	var output = await bubble_sort(input, animate)
	var elapsed = (Time.get_ticks_usec() - start_time) / 1000.0
	$Output.text = "Kimenet: " + str(output)
	$Status.text = "Kész. %.3f ms (%s)" % [elapsed, "animációval" if animate else "animáció nélkül"]
	refresh()
	for control in [$Start, $Reset, $Size, $Order, $Speed]:
		control.disabled = false
	running = false

func _draw():
	if values.is_empty():
		return
	var width = 1020.0 / values.size()
	for i in range(values.size()):
		var color = Color.CORNFLOWER_BLUE
		if i >= values.size() - sorted_count:
			color = Color.SEA_GREEN
		elif active >= 0 and (i == active or i == active + 1):
			color = Color.TOMATO if swapping else Color.GOLD
		var height = 290.0 * values[i] / values.size()
		var x = 40 + i * width
		draw_rect(Rect2(x, 455 - height, maxf(1.0, width - 1), height), color)
		if values.size() <= 12:
			draw_string(ThemeDB.fallback_font, Vector2(x + 5, 445 - height), str(values[i]), HORIZONTAL_ALIGNMENT_LEFT, -1, 20)
