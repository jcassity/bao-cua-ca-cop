extends Node3D

@onready var cup: Node3D = $Cup

@export var cup_down_position: Vector3
@export var cup_up_position: Vector3
@export var cup_move_duration: float = 0.5

@onready var die1: SixSidedDie = $SixSidedDie
@onready var die2: SixSidedDie = $SixSidedDie2
@onready var die3: SixSidedDie = $SixSidedDie3

var die1_pos: Vector3
var die2_pos: Vector3
var die3_pos: Vector3

@onready var standard_camera: PhantomCamera3D = $StandardCamera
@onready var closeup_camera: PhantomCamera3D = $CloseupCamera

var cup_tween: Tween

func _ready() -> void:
	game_start()

func game_start() -> void:
	standard_camera.priority = 1
	closeup_camera.priority = 0
	cup.position = cup_up_position
	die1_pos = die1.position
	die2_pos = die2.position
	die3_pos = die3.position

func roll_dice() -> void:
	if cup_tween:
		cup_tween.kill()
	cup_tween = create_tween()
	cup_tween.tween_property(cup, "position", cup_down_position, cup_move_duration)
	await cup_tween.finished
	die1.position = die1_pos
	die2.position = die2_pos
	die3.position = die3_pos
	die1.roll_dice()
	die2.roll_dice()
	die3.roll_dice()
	await get_tree().create_timer(5.0).timeout
	if cup_tween:
		cup_tween.kill()
	cup_tween = create_tween()
	cup_tween.tween_property(cup, "position", cup_up_position, cup_move_duration)
	standard_camera.priority = 0
	closeup_camera.priority = 1
	await get_tree().create_timer(3.0).timeout
	standard_camera.priority = 1
	closeup_camera.priority = 0
