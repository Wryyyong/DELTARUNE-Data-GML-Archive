var xx = x;
var yy = y;

if (fromsun) {
	x = get_real_x();
	y = get_real_y();
}

if ((con == 0 || (con == 1 && timer < 20)) && showtail && target_object != -4) {
	draw_sprite_ext(spr_kitsune_tail, 0, target_object.bbox_right - 16, target_object.bbox_bottom - 12, 2, 2, 0, c_white, 1);
} else if (fromsun || (con != 0 && !(con == 1 && timer < 20))) {
	if (!fromsun || fromsun_visible) {
		if (fromsun) {
			draw_set_blend_mode(bm_add);
			var xs = image_xscale;
			draw_sprite_ext(spr_sneo_bigcircle, 0, x, y, xs, xs, 0, c_lime, 0.2);
			draw_sprite_ext(spr_sneo_bigcircle, 0, x, y, xs * 1.2, xs * 1.2, 0, c_lime, 0.2);
			draw_set_blend_mode(bm_normal);
		}

		draw_self();
	}

	if (poofframe >= 0)
		draw_sprite_ext(spr_poof, poofframe, (x - 8) + offsetx, (y - 10) + offsety, 0.2, 0.2, 0, c_black, 1);
}

x = xx;
y = yy;
