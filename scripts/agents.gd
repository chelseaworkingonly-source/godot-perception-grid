extends CharacterBody2D

@export var move_speed := 200.0
@export var fov_angle := 120.0 # degrees
@export var view_distance := 300.0

func _physics_process(delta):
    var input_dir = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
    velocity = input_dir * move_speed
    move_and_slide()
    update_fov()

func update_fov():
    # TODO: implement raycast fan for FOV
    # TODO: check occlusion against walls
    pass