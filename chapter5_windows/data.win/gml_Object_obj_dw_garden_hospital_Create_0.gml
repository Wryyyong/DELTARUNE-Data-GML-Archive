layer_set_visible("DEBUG_ASSETS", 0);

if (scr_debug())
	scr_setparty(1, 1);

con = 0;
timer = 0;
init = 0;

for (var i = 0; i < array_length(global.char); i++) {
	if (global.char[i] == 0)
		continue;

	var heal_target = global.char[i];

	if (global.hp[heal_target] <= 0)
		scr_revive(i);

	global.hp[heal_target] = global.maxhp[heal_target];
}

scr_flag_set(1305, scr_flag_get(1305) + 1);

if (scr_flag_get(1305) == 1)
	var intro_event = instance_create(0, 0, obj_room_garden_hospital_intro);
else
	var post_event = instance_create(0, 0, obj_room_garden_hospital_post);
