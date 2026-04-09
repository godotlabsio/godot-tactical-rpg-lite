extends RefCounted
class_name CombatResolver

static func resolve(request: ActionRequest) -> CombatResult:
	var combat_result := CombatResult.new()
	var targets := get_targets_for_request(request)
	for target: Unit in targets:
		combat_result.damage_entries.append({
			"target": target,
			"damage": request.damage_amount,
		})
		if target.health.current_health <= request.damage_amount:
			combat_result.deaths.append(target)
	return combat_result


static func apply_result(combat_result: CombatResult) -> void:
	for entry: Dictionary in combat_result.damage_entries:
		var target: Unit = entry.get("target")
		var damage: int = entry.get("damage", 0)
		if target != null:
			target.take_damage(damage)


static func get_targets_for_request(request: ActionRequest) -> Array[Unit]:
	if not request.targets.is_empty():
		return request.targets
	
	var targets: Array[Unit] = []
	for cell: Vector2i in request.target_cells:
		var target := GridManager.grid_service.get_grid_occupied(cell)
		if target == null:
			continue
		if request.attacker != null and target.is_enemy == request.attacker.is_enemy:
			continue
		if targets.has(target):
			continue
		targets.append(target)
	return targets
