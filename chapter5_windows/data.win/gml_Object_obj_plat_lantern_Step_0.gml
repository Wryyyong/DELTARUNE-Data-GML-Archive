if (parallax_depth > 0) {
	depth = 16500000;
} else if (!depthset && !is_marker) {
	depthset = true;
	scr_plat_wallcast();

	if (!minigame)
		depth += 399;
	else
		depth += 100;

	xstart = x;
	ystart = y;
}

if (depthset) {
	timer_inc = scr_approach(timer_inc, 1, 0.1);
	x_timer += (x_freq * 0.1 * timer_inc);
	x = xstart + (x_amp * sin(x_timer));
	y_timer += (y_freq * 0.1 * timer_inc);
	y = ystart + (y_amp * sin(y_timer));
	z_timer += (z_freq * 0.1 * timer_inc);
	parallax_z = z_amp * sin(z_timer);
}

if (explodetimer > 0 && instance_exists(obj_plat_player)) {
	explodetimer++;

	if (explodetimer >= 4) {
		var dir = point_direction(x, y, obj_plat_player.x, obj_plat_player.y);

		for (var i = 0; i < 3; i++) {
			with (instance_create(x, y, obj_plat_bulletred)) {
				direction = ((i - 1) * 20) + dir;
				scr_lerpvar("speed", 0.1, 10, 25);
				image_angle = direction;
				sprite_index = spr_faqua_knife_cracked;
				image_speed = 0;
				depth = other.depth + 1;
				image_xscale = 1;
				image_yscale = 1;
				scr_lerpvar("image_xscale", image_xscale, 2, 15);
				scr_lerpvar("image_yscale", image_yscale, 2, 15);
				lifetime = 200;
				damage = 25;
			}
		}

		with (instance_create_depth(x, y, depth, obj_plat_vfx)) {
			sprite_index = spr_smokepuff;
			image_speed = 2;
		}

		destroy_self();
	}
}
