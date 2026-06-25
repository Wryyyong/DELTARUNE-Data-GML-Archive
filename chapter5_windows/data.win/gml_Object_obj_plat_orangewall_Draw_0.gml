var xx = x;
var plata = 0;
var platb = 1;
var yy = y + (40 * plata);
var xs = image_xscale;
var ys = 2 * platb;

if (is_broken) {
	xs = image_xscale;
	ys = 2 * platb;
	draw_sprite_ext(spr_plat_orangewall_broken_back, 0, xx, (yy + 40) - (40 * (1 - plata)), xs, ys, image_angle, image_blend, image_alpha);
	xx += (lengthdir_y(ys + plata, image_angle) * 40);
	yy += (lengthdir_x(ys + plata, image_angle) * 40);
	xs = image_xscale;
	ys = image_yscale - (4 * platb);
	draw_sprite_ext(spr_plat_orangewall_broken_loop_back, 1, xx, yy, xs, (ys * 0.5) - (2 * plata), image_angle, image_blend, image_alpha);
	xx += (lengthdir_y(ys, image_angle) * 40);
	yy += ((lengthdir_x(ys, image_angle) * 40) - (80 * plata));
	xs = image_xscale;
	ys = 2 * platb;
	draw_sprite_ext(spr_plat_orangewall_broken_back, 1, xx, yy, xs, ys, image_angle, image_blend, image_alpha);
	var cenx = sprite_width / 4;
	var _width = abs(sprite_width) / 2;
	var _height = abs(sprite_height) / 2;
	var _btime = 6;

	if (!surface_exists(fusurface) && break_timer < _btime) {
		if (!surface_exists(fusurface))
			fusurface = surface_create(_width, _height);

		surface_set_target(fusurface);
		draw_clear_alpha(c_black, 0);
		draw_sprite_ext(spr_plat_orangewall_intact_slice, 0, _width / 2, 0, 1, _height / 80, 0, c_white, 1);
		draw_sprite_ext(spr_plat_orangewall_texture, 0, _width / 2, 0, 0.5, _height / 80, image_angle, image_blend, image_alpha);
		surface_reset_target();
	}

	if (break_timer < _btime) {
		surface_set_target(fusurface);
		gpu_set_blendmode(bm_subtract);
		draw_sprite_stretched(spr_plat_orangewall_break_top, break_timer, 0, 0, _width, impact_y / 2);
		draw_sprite_stretched(spr_plat_orangewall_break_bottom, break_timer, 0, impact_y / 2, _width, (sprite_height / 2) - (impact_y / 2));
		gpu_set_blendmode(bm_normal);
		surface_reset_target();
		draw_surface_ext(fusurface, x - (sign(xs) * _width), y, sign(xs) * 2, 2, 0, c_white, 1);
		break_timer++;
	} else if (surface_exists(fusurface)) {
		surface_free(fusurface);
	}
} else {
	draw_sprite_ext(spr_plat_orangewall_intact, 0, xx, (yy + 40) - (40 * (1 - plata)), xs, ys, image_angle, image_blend, image_alpha);
	draw_sprite_ext(spr_plat_orangewall_intact_border, 0, xx, (yy + 40) - (40 * (1 - plata)), xs, ys, image_angle, image_blend, image_alpha);
	xx += (lengthdir_y(ys + plata, image_angle) * 40);
	yy += (lengthdir_x(ys + plata, image_angle) * 40);
	xs = image_xscale;
	ys = image_yscale - (4 * platb);
	draw_sprite_ext(spr_plat_orangewall_intact, 1, xx, yy, xs, ys - (2 * plata), image_angle, image_blend, image_alpha);
	draw_sprite_ext(spr_plat_orangewall_intact_border, 1, xx, yy, xs, ys - (2 * plata), image_angle, image_blend, image_alpha);
	xx += (lengthdir_y(ys, image_angle) * 40);
	yy += ((lengthdir_x(ys, image_angle) * 40) - (80 * plata));
	xs = image_xscale;
	ys = 2 * platb;
	draw_sprite_ext(spr_plat_orangewall_intact, 2, xx, yy, xs, ys, image_angle, image_blend, image_alpha);
	draw_sprite_ext(spr_plat_orangewall_texture, 0, xx, y + (40 * plata), 0.5 * xs, sprite_height / 160, image_angle, image_blend, image_alpha);
	draw_sprite_ext(spr_plat_orangewall_intact_border, 2, xx, yy, xs, ys, image_angle, image_blend, image_alpha);
}
