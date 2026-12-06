extends Node2D

var grid_width = 1
var grid_height = 1
var tile_size = 64

var plot_path = preload("res://scenes/farm_land.tscn")

func _ready():
	for x in range(grid_width):
		for y in range(grid_height):
			var plot = plot_path.instantiate()
			add_child(plot)
			
			#Makes the Node2d the center point for easier control
			plot.position = Vector2(
				x * tile_size - (grid_width * tile_size / 2.0) + tile_size / 2.0,
				y * tile_size - (grid_height * tile_size / 2.0) + tile_size / 2.0
			)
