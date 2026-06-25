plot_check_on = false;
plot_post = 0;
turnofflayers("DEBUG");

if (scr_debug())
	scr_setparty(1, 1);

con = 0;
timer = 0;
init = 0;
white = scr_marker(-10, -10, spr_whitepixel);

with (white) {
	scr_make_fixed_size(room_width + 20, room_height + 20);
	depth = -8000;
}

marker_flowery = scr_makemarker_fromstruct(findspriteinfo(spr_flowery_not_feeling_too_great_b, "DEBUG_ASSETS"), true);

with (marker_flowery) {
	scr_depth();
	depth += 200;
}

flowery_draw_func = function() {
	if (visi) {
		draw_self();
		gpu_set_fog(true, color, 0, 0);
		draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, image_blend, fog_amt);
		gpu_set_fog(false, c_white, 0, 0);
		draw_set_colour(c_white);
	}
};

marker_flowery.color = c_white;
marker_flowery.fog_amt = 0;
marker_flowery.visi = true;
marker_flowery.circle_rad = 0;
marker_flowery.draw_func = method(marker_flowery, flowery_draw_func);
