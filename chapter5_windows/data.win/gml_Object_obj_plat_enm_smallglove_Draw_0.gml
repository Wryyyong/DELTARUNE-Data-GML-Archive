if (is_culled)
	exit;

var xs = image_xscale;
var ys = image_yscale;
var _alpha = 1;

if (standby) {
	_alpha = image_alpha;
	image_alpha = 0.5;
}

image_xscale *= xscale_mod;
image_yscale *= yscale_mod;

if (con >= 0 && i_ex(obj_plat_player) && !standby) {
	var indicator_alpha = lerp(0.5, 0, clamp01(parallax_depth * 5));
	draw_sprite_ext(spr_forange_glove_direction_indicator, 0, x, y, image_xscale, image_yscale * 2, hit_angle - 90, c_orange, indicator_alpha * image_alpha);
}

event_inherited();

if (standby)
	image_alpha = _alpha;

image_xscale = xs;
image_yscale = ys;
