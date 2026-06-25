event_inherited();
myencounter = 206;
sprite_index = spr_tree_fox_idle;
touchsprite = sprite_index;
depth = 900000;
alarm[0] = stamprate;

if (vertical)
	vspeed = startspeed * walking;
else
	hspeed = startspeed * walking;

noAlertSound = false;
special = !walking;
last_step_pos = x;
stalled = 0;
__speedmem = 0;
