if (!init) {
	image_xscale = 2;
	image_yscale = 2;
}

if (!init)
	init = true;

if (!surface_exists(clip_surface))
	clip_surface = surface_create(mask_width, mask_height);

if (count > 0)
	y = fusuma[0].y;

draw_set_color(c_white);
surface_set_target(clip_surface);
draw_clear_alpha(c_black, 0);
var _sx = 0;
var _sy = 0;
var clip_x = 0;
var clip_y = y;
var _camerax = camerax();
var _cameray = cameray();
count = array_length(mask_objects);
gpu_set_fog(1, c_black, 0, 0);

with (obj_plat_enm_smallglove) {
	if (visible && depth > other.depth)
		draw_self_ext(7628, undefined, x - other.x, y - other.y);
}

with (obj_plat_enm_glovespawner) {
	if (visible && depth > other.depth)
		draw_self_ext(sprite_index, undefined, x - other.x, y - other.y);
}

draw_set_blend_mode(bm_normal);
gpu_set_fog(0, c_white, 0, 0);
surface_reset_target();
gpu_set_blendmode(bm_normal);
draw_surface_part_ext(clip_surface, clamp(_camerax - x, 0, mask_width), clamp(_cameray - y, 0, mask_height), clamp((x + mask_width) - camerax(), 0, min(mask_width, 640)), clamp((y + mask_height) - _cameray, 0, min(mask_height, 480)), x, max(y, _cameray), 1, 1, 16777215, 0.25);
