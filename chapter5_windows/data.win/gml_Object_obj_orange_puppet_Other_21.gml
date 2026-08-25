draw_puppet = function(arg0) {
	if (puppet_alpha <= 0 && omega_alpha <= 0)
		exit;

	if (!surface_exists(prerender_surface))
		prerender_surface = surface_create(200, 200);

	if (!surface_exists(puppet_surface))
		puppet_surface = surface_create(puppet.w, puppet.h);

	surface_set_target(puppet_surface);
	gpu_set_colorwriteenable(true, true, true, true);
	gpu_set_alphatestenable(true);
	draw_clear_alpha(c_white, 0);

	for (var i = 0; i < 4; i++) {
		with (parts[i]) {
			if (visible) {
				if (scr_debug() && keyboard_check(vk_backspace)) {
					var col = [255, 16711680, 65535, 16711935];
					draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, col[i], 0.9);
					draw_sprite_ext(spr_pxwhite, 0, x, y, 1, 1, 0, c_white, 1);
				} else {
					draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, c_black, 1);
				}
			}
		}
	}

	surface_reset_target();

	if (going_omega) {
		omega_alpha = scr_approach(omega_alpha, 1, 0.1);
		puppet_alpha = scr_approach(puppet_alpha, 0, 0.1);
	} else {
		omega_alpha = scr_approach(omega_alpha, 0, 0.1);
		puppet_alpha = scr_approach(puppet_alpha, 1, 0.1);
	}

	shakex = -shakex;
	shakey = -shakey;

	if (puppet_alpha > 0) {
		if (arg0) {
			gpu_set_colorwriteenable(true, true, true, true);
			gpu_set_alphatestenable(false);
		}

		var xx = 100;
		var yy = 150;
		surface_set_target(prerender_surface);
		draw_clear_alpha(c_white, 0);
		gpu_set_tex_filter(1);
		draw_surface_ext(puppet_surface, puppet.x + shakex, puppet.y + shakey, puppet.image_xscale, puppet.image_yscale, puppet.angle, c_white, 1);
		gpu_set_tex_filter(0);
		surface_reset_target();

		if (arg0) {
			gpu_set_colorwriteenable(true, true, true, false);
			gpu_set_alphatestenable(true);
		}

		draw_surface_ext(prerender_surface, drawx - (xx * 2), drawy - (yy * 2), 2, 2, 0, c_black, image_alpha * puppet_alpha);
	}

	if (abs(shakex) != 0) {
		shakex = (abs(shakex) - shakexreduct) * sign(shakex);

		if (abs(shakex) < shakexreduct)
			shakex = 0;
	}

	if (abs(shakey) != 0) {
		shakey = (abs(shakey) - shakeyreduct) * sign(shakey);

		if (abs(shakey) < shakeyreduct)
			shakey = 0;
	}

	if (omega_alpha > 0) {
		animation_timer++;

		if (arg0) {
			gpu_set_colorwriteenable(true, true, true, true);
			gpu_set_alphatestenable(false);
		}

		if (surface_get_height(prerender_surface) < 300) {
			surface_free(prerender_surface);
			prerender_surface = surface_create(200, 300);
		}

		var xx = 100;
		var yy = 150;
		surface_set_target(prerender_surface);
		draw_clear_alpha(c_white, 0);
		var sign_xscale = sign(image_xscale);
		var sign_yscale = sign(image_yscale);
		var ix = floor(image_index);
		var xs = image_xscale;
		var ys = image_yscale;
		var base_angle = animation_timer * omega_speed;
		var amplitude = 20 + (20 * sin((animation_timer / 20) * omega_speed));

		for (var i = 0; i < 6; i++) {
			var angle = base_angle + (60 * i);
			var xxx = lengthdir_x(amplitude, angle);
			var yyy = lengthdir_y(amplitude, angle);
			draw_sprite_ext(spr_orange_omega_glove, 0, xx + xxx, yy + yyy, xs, ys, 180 + angle, c_white, 1);
		}

		surface_reset_target();

		if (arg0) {
			gpu_set_colorwriteenable(true, true, true, false);
			gpu_set_alphatestenable(true);
		}

		draw_surface_ext(prerender_surface, drawx - (xx * 2), drawy - (yy * 2), 2, 2, 0, c_black, image_alpha * omega_alpha);
	}
};
