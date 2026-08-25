if (neutralize_effect) {
	image_xscale = 0;
	image_yscale = 0;
	neutralized = 60;

	for (var i = 0; i < 4; i++) {
		var xx = x;
		var yy = y + (40 * i);
		var paperscraps = instance_create_depth(xx, yy, depth - 3, obj_marker_fancy);

		with (paperscraps) {
			sprite_index = spr_falling_petal;
			image_blend = merge_color(c_blue, c_aqua, 0.5);
			image_speed = random_range(0.2, 0.25);
			scr_darksize();
			timer = 0;
			swaydirection = (i * 2) - 1;
			hspeed = random_range(-4, 4);
			vspeed = random_range(-14, -6);
			friction = 0.4;
			gravity = 0.4;
			gravity_direction = 270;
			var doomtime = 30;
			scr_lerpvar("image_alpha", 2, 0, doomtime);
			scr_doom(self, doomtime);
		}
	}
}
