if (help_bullet_lines) {
	if (!surface_exists(bullet_surface_left))
		bullet_surface_left = surface_create(480, 240);

	if (!surface_exists(bullet_surface_right))
		bullet_surface_right = surface_create(480, 240);

	surface_set_target(bullet_surface_left);
	draw_clear_alpha(c_black, 0);
	var lb = last_bullet;
	var halfwidth = 0.5 * surface_get_width(bullet_surface_left);
	var cx = x;
	var cy = y;

	while (lb != -4) {
		with (lb) {
			var pb = previous_bullet;

			if (instance_exists(pb))
				d_line_width_color((halfwidth + ((x - cx) / 2)) - (8 * image_xscale), (y - cy) / 2, (halfwidth + ((pb.x - cx) / 2)) - (8 * pb.image_xscale), (pb.y - cy) / 2, 2, 16777215, 16777215);

			lb = previous_bullet;
		}
	}

	gpu_set_blendmode_ext_sepalpha(bm_zero, bm_one, bm_zero, bm_src_alpha);
	draw_sprite_ext(spr_gradient20, 0, 0, 40, halfwidth, 2, 0, c_white, 1);
	gpu_set_blendmode(bm_normal);
	surface_reset_target();
	surface_set_target(bullet_surface_right);
	draw_clear_alpha(c_black, 0);
	lb = last_bullet;

	while (lb != -4) {
		with (lb) {
			var pb = previous_bullet;

			if (instance_exists(pb))
				d_line_width_color(halfwidth + ((x - cx) / 2) + (8 * image_xscale), (y - cy) / 2, halfwidth + ((pb.x - cx) / 2) + (8 * pb.image_xscale), (pb.y - cy) / 2, 2, 16777215, 16777215);

			lb = previous_bullet;
		}
	}

	gpu_set_blendmode_ext_sepalpha(bm_zero, bm_one, bm_zero, bm_src_alpha);
	draw_sprite_ext(spr_gradient20, 0, 0, 40, halfwidth, 2, 0, c_white, 1);
	gpu_set_blendmode(bm_normal);
	surface_reset_target();
	var yy = y;
	var xx = x - (halfwidth * 2);
	var maxpulse = 12;

	for (var i = 0; i < maxpulse; i++) {
		var x1 = x - (halfwidth * 2) - ((effecttimer * 2) % 30) - (30 * i);
		var x2 = (x - (halfwidth * 2)) + ((effecttimer * 2) % 30) + (30 * i);
		var alph = ((maxpulse - i) / maxpulse) - ((1 / maxpulse) * ((effecttimer % 15) / 15));
		var col = merge_color(c_blue, c_yellow, clamp01(alph * alph));
		draw_surface_ext(bullet_surface_left, x1, yy, 2, 2, 0, col, alph);
		draw_surface_ext(bullet_surface_right, x2, yy, 2, 2, 0, col, alph);
	}

	draw_surface_ext(bullet_surface_left, xx, yy, 2, 2, 0, c_white, 1);
	draw_surface_ext(bullet_surface_right, xx, yy, 2, 2, 0, c_white, 1);
}

if (auraalph > 0) {
	var t = current_time * 0.035;
	shader_replace_simple_set_hook(18);
	shader_set_uniform_f(u_alpha, auraalph);
	shader_set_uniform_f(u_patternangle, 55);
	shader_set_uniform_f(u_patterncount, 3);
	shader_set_uniform_f(u_time, 0.033 * t, 0.333 + (0.333 * t), 0.666 + (0.333 * t));
	shader_set_uniform_f(u_holoangle, 0);
	scr_draw_outline(2, 8421504, auraalph);
	shader_replace_simple_reset_hook();
}

event_inherited();

if (auraalph > 0) {
	shader_replace_simple_set_hook(18);
	gpu_set_blendmode(bm_add);
	var blend = image_blend;
	var ia = image_alpha;
	image_blend = c_white;
	image_alpha = 0.7;
	draw_self();
	image_alpha = ia;
	image_blend = blend;
	gpu_set_blendmode(bm_normal);
	shader_replace_simple_reset_hook();
}
