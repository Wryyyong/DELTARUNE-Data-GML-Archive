timer++;

if (global.flag[1914] == 0) {
	draw_sprite_ext(scr_84_get_sprite("spr_pink_mewers_live_dim"), 0, x, y + sin(timer * 0.1), image_xscale, image_yscale, image_angle, image_blend, image_alpha);
	draw_sprite_ext(scr_84_get_sprite("spr_pink_mewers_live"), 0, x, y + sin(timer * 0.1), image_xscale, image_yscale, image_angle, image_blend, 0.6 + (sin(timer * 0.12) * 0.5));
}

if (global.flag[1914] == 1) {
	draw_sprite_ext(scr_84_get_sprite("spr_pink_mewers_live_dim_easy"), 0, x, y + sin(timer * 0.1), image_xscale, image_yscale, image_angle, image_blend, image_alpha);
	draw_sprite_ext(scr_84_get_sprite("spr_pink_mewers_live"), 0, x, y + sin(timer * 0.1), image_xscale, image_yscale, image_angle, image_blend, 0.6 + (sin(timer * 0.12) * 0.5));
}

if (global.flag[1914] == 2) {
	draw_sprite_ext(scr_84_get_sprite("spr_pink_mewers_live_dim_hard"), 0, x, y + sin(timer * 0.1), image_xscale, image_yscale, image_angle, image_blend, image_alpha);
	draw_sprite_ext(scr_84_get_sprite("spr_pink_mewers_live"), 0, x, y + sin(timer * 0.1), image_xscale, image_yscale, image_angle, image_blend, 0.6 + (sin(timer * 0.12) * 0.5));
}
