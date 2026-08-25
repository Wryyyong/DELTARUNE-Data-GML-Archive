if (global.pause_plat) {
	var i = 0;

	while (i <= flowers)
		i++;

	scr_pause_alarms();
}

image_xscale = abs(image_xscale) * scale;

if (wait > 0)
	wait--;

if (mode == 0 && wait <= 0 && activate) {
	var can_spawn = instance_exists(obj_plat_player);

	if (instance_exists(obj_platswap))
		can_spawn = obj_platswap.mode == 1;

	if (can_spawn && scr_onscreen(id)) {
		if (silent) {
			mode = 1;
			alarm[1] = 1;
		} else {
			if (instance_exists(obj_plat_player) && obj_plat_player.dashing)
				hspeed = obj_plat_player.hspeed;

			alarm[0] = 3 + irandom(3);
			mode = 1;
		}
	}
}
