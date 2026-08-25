var xx = x + (0.5 * sprite_width);
var yy = y + (0.5 * sprite_height);

if (explodetimer > 5) {
	if (instance_exists(obj_yellow_background_controller)) {
		var xa = obj_yellow_background_controller.x;
		var ya = obj_yellow_background_controller.y + 20;
		draw_set_color(c_yellow);
		draw_set_alpha((25 - explodetimer) / 15);
		d_line_width_color(xx, yy, xa, ya, 2, 65535, scr_get_sunset_fade_color());
		draw_set_color(c_white);
		draw_set_alpha(1);
	}
}

if (has_active_plat)
	draw_self();

if (explodetimer > 0) {
	var t = (30 - explodetimer) / 30;
	var alph = min(t * 2, 1);
	var rot = lerp(270, 0, ease_out_quad(alph, 0, 1, 1));
	var xs = lerp(0, 2, ease_out_quad(alph, 0, 1, 1));
	var ys = xs;
	draw_sprite_ext(spr_enemy_yellow_reticle, 0, xx, yy, xs, ys, rot, c_white, alph);
}
