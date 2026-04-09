extends RefCounted
class_name GridVisualizer


var visual_layer: TileMapLayer


func show_grids(grids: Array[Vector2i], color: Color = Color.WHITE) -> void:
	if visual_layer == null:
		return
	visual_layer.clear()
	visual_layer.modulate = color
	visual_layer.set_cells_terrain_connect(grids, 0, 0)


func clear_highlights() -> void:
	if visual_layer == null:
		return
	visual_layer.clear()
