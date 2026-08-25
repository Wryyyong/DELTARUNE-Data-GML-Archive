scr_bullet_init();

with (obj_blue_enemy)
	visible = false;

og_depth = depth;
depth = obj_blue_enemy.depth;
draw_me = true;
timer = 0;
flower_list = ds_list_create();
last_beam = -4;
beam_x = obj_yellow_enemy.x;
beam_y = obj_yellow_enemy.y + 46;
spread_type = 3;
attack_speed = 2;
image_speed = 0.25;
scr_darksize();
scr_lerpvar("y", y, scr_get_box(3) - 120, 8, 1);
scr_script_delayed(scr_var, 8, "direction", 180);
scr_script_delayed(scr_var, 8, "image_speed", 0.5);
scr_script_delayed(scr_var, 32, "draw_me", false);
scr_script_delayed(scr_var, 42, "speed", 0);
scr_script_delayed(scr_lerpvar, 8, "speed", 0, 16, 16);
ending = false;
image = -4;
