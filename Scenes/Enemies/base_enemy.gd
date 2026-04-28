extends CharacterBody2D

@export var speed = 100.0
var player: Node2D = null


# Scripts/BaseEnemy.gd
var health = 3.0

func take_damage(amount):
	health -= amount
	if health <= 0:
		die()

func die():
	# İleride buraya patlama efekti ve puan ekleyeceğiz
	queue_free()


func _ready():
	# Oyun başladığında "player" grubundaki ilk nesneyi (oyuncumuzu) bul
	player = get_tree().get_first_node_in_group("player")

func _physics_process(delta):
	if player:
		# Oyuncuya doğru olan yönü hesapla
		var direction = global_position.direction_to(player.global_position)
		
		# Düşmanın yüzünü oyuncuya dönmesini sağla
		look_at(player.global_position)
		
		# Hızı uygula ve hareket et
		velocity = direction * speed
		move_and_slide()
