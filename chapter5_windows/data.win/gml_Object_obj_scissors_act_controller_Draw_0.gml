failsafe_timer++;

if (failsafe_timer >= 900)
	acttimerstart = true;

if (acttimerstart)
	acttimer++;

if (acttimer >= acttimermax)
	instance_destroy();

if (init == 0) {
	init = 1;

	if (type == 0) {
		player = instance_create(camerax() + (camerawidth() / 2), cameray() + (cameraheight() / 2) + 2, obj_scissors_act_player);
		player.saloncut = saloncut;
		player.valuecut = valuecut;
		player.hypercut = hypercut;
		var a = 0;

		repeat (10) {
			inst = instance_create(camerax() + 320 + lengthdir_x(73, 36 * a), cameray() + lengthdir_y(73, 36 * a) + 171, obj_scissors_act_node_small);
			a++;
		}
	}

	if (type == 1) {
		player = instance_create(camerax() + (camerawidth() / 2), (cameray() + (cameraheight() / 2)) - 12, obj_scissors_act_player);
		player.saloncut = saloncut;
		player.valuecut = valuecut;
		player.hypercut = hypercut;
		inst = instance_create((camerax() + 320) - 58, cameray() + 170 + 59, obj_scissors_act_node_small);
		inst = instance_create((camerax() + 320) - 30, cameray() + 170 + 59, obj_scissors_act_node_small);
		inst = instance_create(camerax() + 320, cameray() + 170 + 59, obj_scissors_act_node_small);
		inst = instance_create(camerax() + 320 + 30, cameray() + 170 + 59, obj_scissors_act_node_small);
		inst = instance_create(camerax() + 320 + 58, cameray() + 170 + 59, obj_scissors_act_node_small);
		inst = instance_create((camerax() + 320) - 58, (cameray() + 170) - 58, obj_scissors_act_node_small);
		inst = instance_create((camerax() + 320) - 30, (cameray() + 170) - 58, obj_scissors_act_node_small);
		inst = instance_create(camerax() + 320, (cameray() + 170) - 58, obj_scissors_act_node_small);
		inst = instance_create(camerax() + 320 + 30, (cameray() + 170) - 58, obj_scissors_act_node_small);
		inst = instance_create(camerax() + 320 + 58, (cameray() + 170) - 58, obj_scissors_act_node_small);
		inst = instance_create((camerax() + 320) - 58, (cameray() + 170) - 30, obj_scissors_act_node_small);
		inst = instance_create((camerax() + 320) - 58, (cameray() + 170) - 0, obj_scissors_act_node_small);
		inst = instance_create((camerax() + 320) - 58, cameray() + 170 + 30, obj_scissors_act_node_small);
		inst = instance_create(camerax() + 320 + 58, (cameray() + 170) - 30, obj_scissors_act_node_small);
		inst = instance_create(camerax() + 320 + 58, cameray() + 170, obj_scissors_act_node_small);
		inst = instance_create(camerax() + 320 + 58, cameray() + 170 + 30, obj_scissors_act_node_small);
	}

	if (type == 2) {
		player = instance_create(camerax() + (camerawidth() / 2), cameray() + (cameraheight() / 2) + 2, obj_scissors_act_player);
		player.saloncut = saloncut;
		player.valuecut = valuecut;
		player.hypercut = hypercut;
		inst = instance_create((camerax() + 320) - 60, cameray() + 170 + 75, obj_scissors_act_node_small);
		inst = instance_create((camerax() + 320) - 30, cameray() + 170 + 75, obj_scissors_act_node_small);
		inst = instance_create(camerax() + 320, cameray() + 170 + 75, obj_scissors_act_node_small);
		inst = instance_create(camerax() + 320 + 30, cameray() + 170 + 75, obj_scissors_act_node_small);
		inst = instance_create(camerax() + 320 + 60, cameray() + 170 + 75, obj_scissors_act_node_small);
		inst = instance_create((camerax() + 320) - 45, cameray() + 170 + 53, obj_scissors_act_node_small);
		inst = instance_create(camerax() + 320 + 45, cameray() + 170 + 53, obj_scissors_act_node_small);
		inst = instance_create((camerax() + 320) - 25, cameray() + 170 + 35, obj_scissors_act_node_small);
		inst = instance_create(camerax() + 320 + 25, cameray() + 170 + 35, obj_scissors_act_node_small);
		inst = instance_create((camerax() + 320) - 30, cameray() + 170 + 10, obj_scissors_act_node_small);
		inst = instance_create(camerax() + 320 + 30, cameray() + 170 + 10, obj_scissors_act_node_small);
		inst = instance_create((camerax() + 320) - 45, (cameray() + 170) - 10, obj_scissors_act_node_small);
		inst = instance_create(camerax() + 320 + 48, (cameray() + 170) - 10, obj_scissors_act_node_small);
		inst = instance_create((camerax() + 320) - 45, (cameray() + 170) - 38, obj_scissors_act_node_small);
		inst = instance_create(camerax() + 320 + 53, (cameray() + 170) - 38, obj_scissors_act_node_small);
		inst = instance_create((camerax() + 320) - 26, (cameray() + 170) - 64, obj_scissors_act_node_small);
		inst = instance_create(camerax() + 320 + 31, (cameray() + 170) - 64, obj_scissors_act_node_small);
		inst = instance_create(camerax() + 320, (cameray() + 170) - 71, obj_scissors_act_node_small);
	}
}

if (type == 0)
	draw_sprite_ext(spr_sheary_circle, 0, camerax() + 320, cameray() + 170, 2, 2, 0, c_white, 1);

if (type == 1)
	draw_sprite_ext(spr_sheary_square, 0, (camerax() + 320) - 2, (cameray() + 170) - 19, 2, 2, 0, c_white, 1);

if (type == 2)
	draw_sprite_ext(spr_sheary_lock, 0, camerax() + 320, cameray() + 170, 2, 2, 0, c_white, 1);
