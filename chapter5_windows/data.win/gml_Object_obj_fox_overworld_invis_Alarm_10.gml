with (obj_mainchara) {
	var mm = scr_heromarker("kr", other.send_back_to_marker);
	x = mm[0];
	y = mm[1];
	global.facing = 0;
}

with (obj_caterpillarchara) {
	if (name == "susie") {
		var mm = scr_heromarker("su", other.send_back_to_marker);
		x = mm[0];
		y = mm[1];
	} else {
		var mm = scr_heromarker("ra", other.send_back_to_marker);
		x = mm[0];
		y = mm[1];
	}
}

scr_caterpillar_interpolate("all");

with (obj_fadeout)
	instance_destroy();

scr_fadein(30);
global.interact = 0;
stalled = 0;
