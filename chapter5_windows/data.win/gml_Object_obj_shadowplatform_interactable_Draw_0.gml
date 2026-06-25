var ys = scr_platswap_yscale();
image_alpha = 1;
var yy = y - (0.6 * sprite_height) - (sprite_height * ys[0] * 0.45);
image_index = lerp(0, 2.9, ys[0]);
draw_sprite_ext(sprite_index, image_index, x, yy, 2, 2, 0, c_white, image_alpha);

with (obj_shadowplatformController) {
	for (var i = 0; i < array_length(shape); i++) {
		var xscale = 2;
		var yscale = 4;

		if (shape[i].sprite_index == spr_dw_shadowplatform_2) {
			xscale = 4;
			yscale = 2;
		}

		if (shape[i].sprite_index == spr_dw_shadowplatform_3) {
			xscale = 4;
			yscale = 6;
		}

		if (shape[i].sprite_index == spr_dw_shadowplatform_4) {
			xscale = 5;
			yscale = 4;
		}

		var pxwidth = 32 / gridwidth;
		var pxheight = 24 / gridheight;
		xscale = xscale * 2 * pxwidth;
		yscale = yscale * 2 * pxheight;
		var xx = lerp(0, (32 * other.image_xscale) - xscale, shape[i].x / gridwidth);
		xx = other.x + 8 + xx;
		var _ys = 1 - min(0.8, other.image_index / 2);
		var yyy = lerp(0, (24 * other.image_yscale) - yscale, shape[i].y / gridheight) * ys[1];
		yyy = ((other.y - 50) + yyy) - (20 * ys[0]);
		draw_sprite_ext(spr_pxwhite, 0, xx + 2, yyy + (1 * ys[0]), xscale - 4, yscale * _ys, 0, #222222, other.image_alpha);
		draw_sprite_ext(spr_pxwhite, 0, xx, yyy + 2 + (1 * ys[0]), xscale, (yscale - 4) * _ys, 0, #222222, other.image_alpha);
	}
}
