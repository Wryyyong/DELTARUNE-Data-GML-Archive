scr_darksize();
image_speed = 0;

with (obj_green_enemy)
	image_alpha = 0;

lifetime = 190;
con = 0;
init = 0;
timer = 0;
timermax = 26;
mode = 2;
target_enemy = "orange";
scr_move_to_point_over_time(xstart - 50, ystart, 3);
