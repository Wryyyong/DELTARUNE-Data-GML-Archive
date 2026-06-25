if (i_ex(obj_plat_player)) {
	if (obj_plat_player.y <= (y + 220) && !obj_plat_player.targetmode)
		depth = obj_plat_player.depth - 13050;
	else
		depth = 1900000;
}

var ys = array_get(scr_platswap_yscale(), 0);
var _arraylength = array_length(offsets);

for (var i = 0; i < _arraylength; i++) {
	if (i == 4)
		draw_sprite_ext(spr_dw_aquashrine_roofglow, roofglow, x, y + (offsets[i][0] * ys * image_yscale), image_xscale, image_yscale * lerp(1, offsets[i][1], ys), 0, c_white, 1);
	else
		draw_sprite_ext(sprite_index, i, x, y + (offsets[i][0] * ys * image_yscale), image_xscale, image_yscale * lerp(1, offsets[i][1], ys), 0, c_white, 1);
}
