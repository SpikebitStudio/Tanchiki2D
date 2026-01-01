extends CharacterBody2D

@onready var animation = $AnimatedSprite2D
@onready var barrel = $Barrel
@onready var muzzle = $Barrel/Muzzle
@export var shell_scene: PackedScene 

var hp = 100
var reload_time = 3.0
var current_reload_time = 0.0
var MAX_SPEED = 30
var STOP_DISTANCE = 150 # Дистанция остановки (в пикселях)
var ACCELERATION = 20.0
var FRICTION = 20.0

func _physics_process(delta):
	# Получаем ссылку на игрока
	var player = get_tree().get_first_node_in_group("Player") as Node2D
	
	if player:
		# 1. Поворачиваемся к игроку (чтобы дуло смотрело на него даже когда стоим)
		look_at(player.global_position)
		# 2. Считаем расстояние до игрока
		var distance = global_position.distance_to(player.global_position)
		# 3. Проверяем: если мы далеко - едем, если близко - стоим
		if distance > STOP_DISTANCE:
			# Едем к игроку
			var direction = (player.global_position - global_position).normalized()
			velocity = direction * MAX_SPEED
			animation.play("Run")
		else:
			# Стоим на месте
			velocity = Vector2.ZERO
			animation.stop()
		velocity = velocity.move_toward(velocity, ACCELERATION * delta)
		barrel.look_at(player.global_position)
		move_and_slide()
		if current_reload_time > 0:
			current_reload_time -= delta
		if current_reload_time <= 0 and distance < STOP_DISTANCE * 1.5:
			enemy_shoot()

func enemy_shoot():
	if shell_scene:
		var shell = shell_scene.instantiate()
		shell.position = muzzle.global_position
		shell.rotation = barrel.global_rotation
		
		shell.is_from_player = false
		shell.shooter = self
		get_tree().root.add_child(shell)
		current_reload_time = reload_time
	
func take_damage(amount):
	hp -= amount
	print("Враг ранен, Осталось: ", hp)
	if hp == 0:
		die()

func die():
	queue_free()
	
	
	
	
	
	
	
	
	
