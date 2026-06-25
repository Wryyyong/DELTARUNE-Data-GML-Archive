event_inherited();

if (phase == 0) {
	if (collision_rectangle(x - 96, y - 128, x, y, obj_growtangle, 1, 1)) {
		phase++;
		image_index = 2;
		image_speed = 0;
	}
}

if (phase == 1) {
	life_time++;

	if (life_time >= (5 + random(15))) {
		life_time = 0;
		phase++;
		image_index = choose(3, 4);
		hspeed = 2 + random(3);
	}
}

if (phase == 2) {
	hspeed = hspeed + 0.002 + random(0.008);
	jump_cycle += 31;

	if (jump_cycle >= 360)
		jump_cycle -= 360;
}

if (phase < 3) {
	if (instance_place(x, y, obj_growtangle)) {
		phase = 3;
		speed = 0;
		image_speed = 0;
		image_index = 5;
		life_time = 0;
	}
}

if (phase == 3)
	life_time++;
