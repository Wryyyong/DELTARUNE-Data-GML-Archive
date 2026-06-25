if (global.pause_plat) {
	alarm[3] += 1;
	alarm[4] += 1;
}

if (spin != 0)
	image_angle += spin;

event_inherited();
