timer++;

if (timer == 5) {
	image_index = 1;
	candy = instance_create(x - 45, y + 34, obj_healing_egg);
	candy.image_speed = 0.25;
	candy.depth = depth - 100;
	candy.image_xscale = 2;
	candy.image_yscale = 2;
	candy.target_enemy = target_enemy;
}

if (target_enemy == "orange") {
	if (timer == 50)
		scr_move_to_point_over_time(xstart, ystart, 7);

	if (timer == 58)
		instance_destroy();
}

if (target_enemy == "green") {
	if (timer == 57)
		scr_move_to_point_over_time(xstart, ystart, 7);

	if (timer == 65)
		instance_destroy();
}

draw_self();
