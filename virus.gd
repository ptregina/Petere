extends Area2D

@export var speed: float = 200.0
var is_dead: bool = false
var direction: Vector2

func _ready():
	body_entered.connect(_on_body_entered)
	
	await get_tree().process_frame
	
	var viewport = get_viewport_rect().size
	var side = randi() % 3
	
	if side == 0:  # top
		position = Vector2(randf_range(50, viewport.x - 50), -50)
	elif side == 1:  # left
		position = Vector2(-50, randf_range(50, viewport.y - 50))
	else:  # right
		position = Vector2(viewport.x + 50, randf_range(50, viewport.y - 50))
	
	var center = viewport / 2
	var random_offset = Vector2(randf_range(-150, 150), randf_range(-150, 150))
	direction = (center + random_offset - position).normalized()

func _process(delta):
	if is_dead:
		return
	position += direction * speed * delta
	
	var viewport = get_viewport_rect().size
	if position.x < -100 or position.x > viewport.x + 100:
		queue_free()
	if position.y < -100 or position.y > viewport.y + 100:
		queue_free()

func _on_body_entered(body):
	if body.name == "Player" and not is_dead:
		is_dead = true
		print("Game Over!")
		
		var label = get_tree().get_first_node_in_group("game_over_label")
		if label != null:
			label.visible = true
		
		body.set_physics_process(false)
		get_tree().root.get_node("Main").game_over()
