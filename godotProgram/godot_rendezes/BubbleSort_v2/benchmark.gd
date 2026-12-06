extends SceneTree

# Run from the project directory with --headless --script benchmark.gd.
func _initialize():
	call_deferred("run_benchmark")

func run_benchmark():
	var scene = load("res://main.tscn").instantiate()
	root.add_child(scene)
	seed(2026)
	var file = FileAccess.open("res://../measurements/results.csv", FileAccess.WRITE)
	if file == null:
		printerr("Cannot open results.csv")
		quit(1)
		return
	file.store_line("n,order,trial,time_us,comparisons,swaps,passes")
	for n in [8, 50, 200, 500]:
		for order in ["sorted", "random", "reverse"]:
			for trial in range(31):
				var input = []
				for i in range(n):
					input.append(i + 1)
				if order == "random":
					input.shuffle()
				elif order == "reverse":
					input.reverse()
				var start = Time.get_ticks_usec()
				var output = await scene.bubble_sort(input, false)
				var elapsed = Time.get_ticks_usec() - start
				for i in range(n):
					if output[i] != i + 1:
						printerr("Incorrect result")
						quit(1)
						return
				if trial > 0:
					file.store_line("%d,%s,%d,%d,%d,%d,%d" % [n, order, trial, elapsed, scene.comparisons, scene.swaps, scene.passes])
	file.close()
	print("Benchmark finished: 360 recorded runs")
	quit()
