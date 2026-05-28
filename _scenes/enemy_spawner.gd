extends Node

@export var enemy_scene: PackedScene
var spawned_enemies: Array = [] # The list to track enemies

func _process(delta) -> void:
	if Input.is_action_just_pressed("ui_accept"):
		spawn_random_enemy()
		
	if Input.is_action_just_pressed("clear_debug"):
		clear_enemies()
		
func spawn_random_enemy()-> void:
	var enemy = enemy_scene.instantiate()
	enemy.position = ScreenManager.get_random_point()
	spawned_enemies.append(enemy)
	add_child(enemy)
	
func clear_enemies() -> void:
	for enemy in spawned_enemies:
		enemy.queue_free()
		
	spawned_enemies.clear()
			
  
   
