extends Area2D

@export var speed = 800.0
@export var damage = 1.0

func _physics_process(delta):
	# Mermiyi kendi baktığı yöne doğru (X ekseni) ilerlet
	var velocity = Vector2.RIGHT.rotated(rotation) * speed
	global_position += velocity * delta

# Ekrandan çıktığında mermiyi yok et (Performans için kritik)
func _on_visible_on_screen_notifier_2d_screen_exited():
	queue_free()

# Bir şeye çarptığında çalışacak sinyal
func _on_body_entered(body):
	if body.is_in_group("enemies"):
		# Eğer düşmanda hasar alma fonksiyonu varsa çalıştır
		if body.has_method("take_damage"):
			body.take_damage(damage)
		
		# Çarptıktan sonra mermiyi yok et
		queue_free()
