var merge_value = 0;
var blend = c_white;

with (obj_battlealphaer) {
	merge_value = battlealpha;
	blend = merge_color(c_white, c_black, battlealpha);
}

draw_surface_ext(static_fusuma_surface, 0, y, 1, 1, 0, blend, 1);
