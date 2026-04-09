extends Node


var grid_service: GridService = GridService.new()
var grid_visualizer: GridVisualizer = GridVisualizer.new()

var _nav_layer: NavLayer
var nav_layer: NavLayer:
	get:
		return _nav_layer
	set(value):
		_nav_layer = value
		grid_service.nav_layer = value

var _visual_layer: TileMapLayer
var visual_layer: TileMapLayer:
	get:
		return _visual_layer
	set(value):
		_visual_layer = value
		grid_visualizer.visual_layer = value