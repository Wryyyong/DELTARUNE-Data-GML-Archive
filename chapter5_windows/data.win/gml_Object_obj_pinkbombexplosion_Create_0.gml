event_inherited();
active = 0;
grazepoints = 2;
target = 4;
damage = 100;

if (i_ex(obj_pink_enemy))
	damage = obj_pink_enemy.damage;

destroyonhit = 0;
friendlyfire = false;
image_index = image_number / 2;
has_drawn = 0;
alarm[0] = 1 + irandom(floor(image_number / 2) - 1);
alarm[2] = 1;
alarm[1] = 6;
