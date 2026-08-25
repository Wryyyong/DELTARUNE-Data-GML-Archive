draw_self();

if (draw_func != -1)
	draw_func();

if (con == 1) {
	var xscale = -2 * sign(fox_x);

	if (xscale == 0)
		xscale = 2;

	draw_set_blend_mode(bm_add);
	var xs = xscale;
	draw_sprite_ext(spr_sneo_bigcircle, 0, x + fox_x, (y - 20) + fox_y, xs, xs, 0, c_lime, 0.2);
	draw_sprite_ext(spr_sneo_bigcircle, 0, x + fox_x, (y - 20) + fox_y, xs * 1.2, xs * 1.2, 0, c_lime, 0.2);
	draw_set_blend_mode(bm_normal);
	draw_sprite_ext(spr_dw_garden_fox_eat, timer / 2, x + fox_x, (y - 20) + fox_y, xscale, 2, 0, c_white, 1);
}
