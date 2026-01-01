extends CharacterBody2D

@export var shell_scene: PackedScene
@onready var animation = $AnimatedSprite2D
@onready var barrel = $Barrel

var hp = 100
var MAX_SPEED = 70.0
var ACCELERATION = 120.0
var FRICTION = 120.0


func _physics_process(delta):
	# Порядок аргументов важен: Влево, Вправо, Вверх, Вниз
	var direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	if direction != Vector2.ZERO:
		# Поворачиваемся к нужному углу не сразу, а постепенно (0.1 - это скорость поворота)
		rotation = lerp_angle(rotation, direction.angle(), 0.1)
		velocity = velocity.move_toward(direction * MAX_SPEED, ACCELERATION * delta)
		animation.play("Run")
	else:
		velocity = velocity.move_toward(Vector2.ZERO, FRICTION * delta)
		animation.stop()
	barrel.look_at(get_global_mouse_position())
	
	if Input.is_action_just_pressed("shoot"):
		shoot()
	
	move_and_slide()

func shoot():
	var shell = shell_scene.instantiate()
	shell.position = $Barrel/Muzzle.global_position
	shell.rotation = $Barrel.global_rotation
	shell.is_from_player = true
	get_tree().root.add_child(shell)

func take_damage(amount):
	hp -= amount
	print("Ай, Игрок ранен, осталось: ", hp)
	if hp == 0:
		die()

func die():
	print("НЕЕТТ, ВЫ ПРОИГРАЛИ!!!")
	set_physics_process(false)
