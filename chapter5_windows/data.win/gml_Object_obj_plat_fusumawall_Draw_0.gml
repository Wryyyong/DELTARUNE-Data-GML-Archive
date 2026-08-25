draw_set_color(c_white);

if (destroyed)
	exit;

if (!is_visible)
	exit;

var merge_value = 0;
image_blend = c_white;

switch (darken_mode) {
	case "OW Only":
		merge_value = 1 - array_get(scr_platswap_yscale(), 0);
		image_blend = merge_color(image_blend, darken_color, merge_value);
		break;

	case "Plat Only":
		merge_value = array_get(scr_platswap_yscale(), 0);
		image_blend = merge_color(image_blend, darken_color, merge_value);
		break;

	case "Always":
		merge_value = 1;
		image_blend = darken_color;
		break;
}

var stalkcol = 16777215;

if (draw_stalks)
	stalkcol = merge_color(framecolor, #1D0710, merge_value);

if (parallax > 0.1) {
	var fc = scr_get_sunset_fade_color();
	var pdepth = 1 - parallax;
	var realdepth = 1 - (pdepth * pdepth);
	image_blend = merge_color(merge_color(image_blend, fc, 0.2), fc, clamp01(realdepth) * 0.5);

	if (draw_stalks)
		stalkcol = merge_color(stalkcol, fc, clamp01(realdepth) * 0.5);
}

with (obj_battlealphaer) {
	merge_value = battlealpha;
	other.image_blend = merge_color(other.image_blend, c_black, battlealpha);
}

if (draw_stalks) {
	var stalkfade = !instance_exists(obj_dw_fcastle_sidepuzzle);
	var xx = bbox_left + 24;
	draw_sprite_ext(spr_pxwhite, 0, xx, bbox_bottom, 4, stalk_height, 0, stalkcol, 1);

	if (stalkfade)
		draw_sprite_ext(spr_gradient20, 0, xx, bbox_bottom + stalk_height, 0.2, min(stalk_height / 20, 4), 0, c_black, 1);

	xx = bbox_right - 28;
	draw_sprite_ext(spr_pxwhite, 0, xx, bbox_bottom, 4, stalk_height, 0, stalkcol, 1);

	if (stalkfade)
		draw_sprite_ext(spr_gradient20, 0, xx, bbox_bottom + stalk_height, 0.2, min(stalk_height / 20, 4), 0, c_black, 1);
}

if (use_render_helper)
	exit;

if (!surface_exists(pattern_surface)) {
	pattern_surface = surface_create(sprite_width, sprite_height);
	create_pattern();
}

draw_surface_part_ext(pattern_surface, 0, 0, sprite_width, lerp(0, sprite_height, (hook_y_offset + 8) / sprite_height_noparallax), x, y, 1, 1, image_blend, image_alpha);
