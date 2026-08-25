if (!surface_exists(surf))
	surf = surface_create(room_width, room_height);

surface_set_target(surf);
draw_clear_alpha(c_white, 0);

with (obj_festival_bulb) {
	timer++;
	alpha = 0.3 + (sin(timer * 0.05) * 0.2);
	var rainbow = other.myrainbow;
	color_timer++;

	if ((color_timer % 5) == 0) {
		merge_value += 0.1;

		if (merge_value > 1) {
			merge_value = 0;
			rainbow_index = scr_wrap(rainbow_index + 1, 0, array_length(rainbow) - 1);
		}
	}

	var col = merge_color(rainbow[rainbow_index], rainbow[scr_wrap(rainbow_index + 1, 0, array_length(rainbow) - 1)], merge_value);
	image_blend = col;
	draw_self();
	gpu_set_blendmode(bm_add);
	draw_sprite_ext(spr_festival_bulb_glow, 0, x, y, 1, 1, image_angle, c_white, alpha * 4);
	gpu_set_blendmode(bm_normal);
}

gpu_set_colorwriteenable(false, false, false, true);
gpu_set_blendmode(bm_subtract);

with (obj_mainchara)
	draw_self();

with (obj_caterpillarchara)
	draw_self();

gpu_set_blendmode(bm_normal);
gpu_set_colorwriteenable(true, true, true, true);
surface_reset_target();
draw_surface(surf, 0, 0);
