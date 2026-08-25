scr_bullet_init();
grazepoints = 12;

with (obj_blue_enemy)
	visible = false;

depth = obj_blue_enemy.depth;
scr_darksize();
image_speed = 0;

with (obj_blue_enemy)
	other.image_index = image_index;

timer = 0;
grow_y = 0;
sin_counter = 0;
sin_multiplier = 1;
goal_xsign = 1;
goal_ysign = choose(1, -1);
box_goal_x = 64 + irandom(16);
box_goal_y = 32 + irandom(8);
spin_counter = 0;
x_anchor = obj_growtangle.x;
y_anchor = obj_growtangle.y;
xspeed = 0;
yspeed = 0;
mode = 1;
dancer_counter = 0;
wobble_speed = 24;
dancer_speed_counter = 0;
bul_dir = choose(1, -1);
ending = false;
