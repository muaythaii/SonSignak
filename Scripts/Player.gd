extends CharacterBody2D

@export var rotation_speed = 10.0
@export var fire_rate = 0.5
@export var detection_radius = 300.0

var target: Node2D = null

@onready var detection_shape = $DetectionRange/CollisionShape2D
@onready var fire_timer = $FireTimer
@onready var muzzle = $Muzzle
@onready var bullet_scene = preload("res://Scenes/Projectiles/Bullet.tscn")

func _ready():
	# Başlangıç ayarları
	detection_shape.shape.radius = detection_radius
	fire_timer.wait_time = fire_rate

func _physics_process(delta):
	find_closest_target()
	
	if target:
		# Hedefe dön
		var angle_to_target = (target.global_position - global_position).angle()
		global_rotation = lerp_angle(global_rotation, angle_to_target, rotation_speed * delta)

func find_closest_target():
	var enemies = get_tree().get_nodes_in_group("enemies")
	var closest_distance = INF
	var new_target = null
	
	for enemy in enemies:
		var distance = global_position.distance_to(enemy.global_position)
		if distance < detection_radius and distance < closest_distance:
			closest_distance = distance
			new_target = enemy
	
	target = new_target

func _on_fire_timer_timeout():
	if target:
		shoot()

func shoot():
	# Mermiyi oluştur ve fırlat
	var bullet = bullet_scene.instantiate()
	get_tree().root.add_child(bullet)
	bullet.global_position = muzzle.global_position
	bullet.rotation = global_rotation
