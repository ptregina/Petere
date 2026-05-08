extends Node2D

@export var virus_scene: PackedScene
@export var spawn_interval: float = 0.5
@export var spawn_speed_range: Vector2 = Vector2(150, 300)

var timer: Timer

func _ready():
	timer = Timer.new()
	timer.wait_time = spawn_interval
	timer.autostart = true
	timer.one_shot = false
	add_child(timer)
	timer.timeout.connect(_on_Timer_timeout)

func _on_Timer_timeout():
	var virus_instance = virus_scene.instantiate()
	get_parent().add_child(virus_instance)
	virus_instance.set("speed", randf_range(spawn_speed_range.x, spawn_speed_range.y))
