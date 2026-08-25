var trig = false;

if ((place_meeting(x, y, obj_mainchara) && customhitbox == 0) || (customhitbox == 1 && hitvar != -4))
	trig = true;

if (instance_exists(obj_dw_fcastle_sandtrap)) {
	trig = instance_exists(collision_rectangle(x + 19, y + 81, x + 83, y + 111, obj_mainchara, true, false));

	if (trig) {
		scr_flag_set_ext(1762, 2, 1, 2);

		with (obj_dw_fcastle_sandtrap_shihat)
			instance_destroy();

		encounterflag = obj_dw_fcastle_sandtrap.shiencounterflag;
		myencounter = 202;
	}
}

if (trig) {
	if (global.interact == 0 || global.interact == 4) {
		if (encounterflag > 0)
			global.flag[54] = encounterflag;

		event_user(0);
	}
}
