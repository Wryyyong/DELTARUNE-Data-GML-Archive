for (var i = 0; i < 20; i++) {
	var splash = instance_create_depth(x + (0.5 * sprite_width), y + (0.5 * sprite_height), depth - 6000, obj_marker_fancy);

	with (splash) {
		sprite_index = spr_bread_chunk;
		image_speed = 0;
		image_xscale = random_range(1, 3);
		image_yscale = random_range(1, 3);
		image_index = choose(0, 1);
		direction = random_range(0, 360);
		speed = random_range(5, 12);
		gravity = 0.5;
		image_angle = direction;
		var doom = random_range(30, 90);
		scr_doom(self, doom);
		scr_lerpvar("image_alpha", 1 + random_range(0, 3), 0, doom);

		step_func = function() {
			image_angle = direction;
		};
	}
}

image_index = 1;
snd_play(snd_splat);
scr_flag_set_ext(1399, 0, 1, 2);
alarm[11] = 1;

with (obj_dw_garden_hopschef)
	event_user(4);
