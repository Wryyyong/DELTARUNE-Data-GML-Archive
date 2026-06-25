layer_set_visible("DEBUG_ASSETS", 0);
con = 0;
timer = 0;
init = 0;
bgbridge = instance_create(0, 0, obj_marker_fancy);

with (bgbridge) {
	depth = 10800000;

	draw_func = function() {
		var yoff = 0;
		var _cx = camera_get_view_x(view_camera[0]);
		var _cy = camera_get_view_y(view_camera[0]);
		var ys = array_get(scr_platswap_yscale(), 0);

		if (instance_exists(obj_parallax_cliffs))
			yoff = 432 + (ys * -160) + (-435 + obj_parallax_cliffs.horizon_offset_default);

		var _yy = ((room_height - (sprite_get_height(spr_sunrise_bridge) * 2)) + 120) - yoff;
		scr_draw_sprite_tiled_area(spr_sunrise_bridge, 0, _cx * 0.6, _yy, 0, _yy, room_width, room_height, 2, 2, c_white, 1);
		draw_sprite_ext(spr_pxwhite, 0, 0, _yy - ((1 - ys) * 24), room_width, (1 - ys) * 24, 0, #4B314F, 1);
	};
}
