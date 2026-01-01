extends Area2D

@export var speed = 400
@export var damage = 25

var is_from_player = true
var shooter = null

func _physics_process(delta):
	position += transform.x * speed * delta


func _on_body_entered(body):
	# 1. Игнорируем стрелка (чтобы не убить себя)
	if body == shooter:
		return 

	# 2. Если пуля ОТ ИГРОКА -> бьет ВРАГОВ
	if is_from_player:
		if body.is_in_group("Enemy"):
			if body.has_method("take_damage"): # Проверяем, умеет ли враг получать урон
				body.take_damage(damage)
			queue_free() # Удаляем пулю
			
	# 3. Если пуля ОТ ВРАГА -> бьет ИГРОКА
	else:
		if body.is_in_group("Player"):
			if body.has_method("take_damage"):
				body.take_damage(damage)
			queue_free()
	if not body.is_in_group("Enemy") and body.name != "Player":
		queue_free()
	
	
func _on_visible_on_screen_notifier_2d_screen_exited():
	queue_free()
