event_inherited();

if (hp > 0) {
	draw_set_blend_mode(bm_add);
	var glow_alpha = 0.6 + (0.25 * sin(fx_timer));

	if (auraalph > 0)
		draw_self_ext(undefined, undefined, undefined, undefined, undefined, undefined, undefined, 255, auraalph * 0.2);

	draw_self_ext(4092, undefined, undefined, undefined, undefined, undefined, undefined, 255, glow_alpha);
	draw_set_blend_mode(bm_normal);
}

if (laser_width > 0 && !killed) {
	var ang = 0;
	var spr = 7595;
	var col = 16777215;

	if (con == 1) {
		col = 65535;
		spr = 3637;
		ang = image_angle + 180;
	}

	draw_sprite_ext(spr, 0, x, bbox_bottom + 24, laser_width * 3, 3, ang, col, contimer / 30);
}
