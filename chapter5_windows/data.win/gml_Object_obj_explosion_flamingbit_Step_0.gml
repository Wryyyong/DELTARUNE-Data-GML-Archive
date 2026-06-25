if (y >= floor_y) {
	floor_y += random(vspeed * 3);
	vspeed = -vspeed * 0.75;
	hspeed *= 0.9;
}

life_time--;

if (life_time <= 0)
	instance_destroy();
