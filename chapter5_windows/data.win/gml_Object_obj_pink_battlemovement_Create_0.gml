with (obj_pink_enemy)
	visible = false;

image_xscale = 2;
image_yscale = 2;
image_speed = 0.334;
mode = 0;
phase = 0;
pattern_time = 0;
animation_time = 0;
grid_x = irandom(3);
grid_y = irandom(3);
pattern_variant = irandom(3);
ammo = 0;
ammo_b = 0;
ammo_max = 0;
shots = 0;
shots_total = 0;
pattern_repeat = 0;
list_bomb = ds_list_create();
list_bomb_xy = ds_list_create();
bigbomb_id = -4;
ammo_doki = 3;
list_burnt = ds_list_create();
start_x = x;
start_y = y;
dest_x = x;
dest_y = y;
wave_angle = 90;
wave_speed = 0;
shake_x = 0;
shake_y = 0;
flash_amount = 0;
on_the_box = false;
box_y_original = 0;

with (obj_growtangle)
	other.box_y_original = y;

box_pushdown_dest = 0;
box_pushdown_real = 0;
air_time = 1;
air_height = 90;
