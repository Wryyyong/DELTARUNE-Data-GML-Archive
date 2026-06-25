event_inherited();
target = 4;
damage = 100;

if (i_ex(obj_pink_enemy))
	damage = obj_pink_enemy.damage;

element = 6;
grazepoints = 2;
active = 0;
destroyonhit = 0;
sprite_index = spr_pinkzap_thick;
wave_dir = random(360);
mode = 1;
highlight = 0;
image_speed = 1;
image_index = 0;
alarm[0] = 2;
life_time = 0;
image_alpha = 0;
tunnel_lane_layer = 0;
direction = random(360);
pattern_speed = choose(-1, 1) * (2 + random(4));
speed = abs(pattern_speed);
