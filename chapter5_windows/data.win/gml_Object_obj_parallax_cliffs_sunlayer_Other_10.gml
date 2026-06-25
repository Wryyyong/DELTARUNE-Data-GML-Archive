if (!simple && !daddy.sun_visible)
	exit;

index++;
var sun_idx = 0;
var _sc = sun_colors_1;

if (!surface_exists(surf))
	surf = surface_create(400, 300);

var _horizon_offset = 0;

if (!simple) {
	_horizon_offset = daddy.horizon_offset_default;
	x = camera_get_view_x(view_camera[0]) + 320;
	y = camera_get_view_y(view_camera[0]) + _horizon_offset + 45;
}

var sun = self;
surface_set_target(surf);
draw_clear_alpha(c_white, 0);

with (obj_parallax_cliffs) {
	sun_idx = sun_colour;
	other.x += (sunx * 200);
	other.y += (((-40 + extra_y_offset) - (suny * 80)) + (array_get(scr_platswap_yscale(), 0) * horizon_offset_platswap));

	for (var i = 0; i < sun_glow_markers_arraysize; i++) {
		with (sun_glow_markers[i]) {
			image_blend = _sc[sun_idx];
			x = 200;
			y = 150;
			draw_self();
		}
	}
}

with (obj_parallax_cliffs_simple) {
	other.x += 120;
	other.y -= 24;

	for (var i = 0; i < sun_glow_markers_arraysize; i++) {
		with (sun_glow_markers[i]) {
			image_blend = _sc[sun_idx];
			x = 200;
			y = 150;
			draw_self();
		}
	}
}

draw_sprite_ext(spr_parallax_cliffs_sunlayer_base, index, 200, 150, 1, 1, 0, sun_colors_1[sun_idx], 1);
draw_sprite_ext(spr_parallax_cliffs_sunlayer_rim, index, 200, 143, 1, 1, 0, sun_colors_2[sun_idx], 1);
surface_reset_target();
draw_surface_ext(surf, x - 400, y - 300, 2, 2, 0, c_white, 1);
