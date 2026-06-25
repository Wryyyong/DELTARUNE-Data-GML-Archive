if (is_culled) {
	lerptimer = 0;
	var yy = y_ow;

	if (instance_exists(obj_plat_player))
		yy = y_plat;

	if (x != xstart)
		x = scr_approach(x, xstart, 2);

	if (y != yy)
		y = scr_approach(y, yy, 2);

	exit;
}

image_index = (angle + 12.25 + 360) / 22.5;
var orb_blend = orb_col;

if (minigame_tag == 0) {
	image_blend = merge_color(c_white, c_black, disabled_lerp * 0.5);
	orb_blend = merge_color(orb_col, c_black, disabled_lerp * 0.5);
}

if (draw_yellow) {
	var myangle = 0;

	if (leaves != -4)
		myangle = point_direction(leaves.x, leaves.y, x, y);

	draw_sprite_ext(spr_yellow_tied_up, yellow_index, x, y, image_xscale, image_yscale, myangle - 90, c_white, 1);
}

var _dist = 9999;

if (instance_exists(leaves)) {
	var _hitstop = max(0, bulb_hitstop);
	_dist = point_distance(leaves.x, leaves.y, x, y);
	var distx = x - leaves.x;
	var disty = y - leaves.y;
	var ang = 90 + leaves.image_angle;
	leaves.image_blend = image_blend;

	for (var i = 0; i < array_length(arc_increments); i++) {
		var t = arc_increments[i];
		var xs = image_xscale;

		if (_hitstop > 0)
			xs += (max(sin((-9.42477796076938 - (t * 4)) + (3 * ((7 - _hitstop) / 8))), 0) * (1 - (_hitstop / 12)));

		var ys = xs;
		draw_sprite_ext(spr_plat_slashpusher_orb, 0, leaves.x + (stem_ease_x(t, 0, 1, 1) * distx), leaves.y + (stem_ease_y(t, 0, 1, 1) * disty), xs, ys, 0, orb_blend, image_alpha);
	}
}

if (closed_state == 1) {
	draw_self();
	exit;
}

if (instance_exists(obj_dw_fcastle_bounce_3) && image_alpha == 1)
	draw_sprite_ext(petal_sprite, petal_index, x + 4, y + 4, image_xscale, image_yscale, 0, c_black, 0.5);

draw_sprite_ext(petal_sprite, petal_index, x, y, image_xscale, image_yscale, 0, image_blend, image_alpha);
draw_self();

if (draw_yellow) {
	var myangle = 0;

	if (leaves != -4)
		myangle = point_direction(leaves.x, leaves.y, x, y);

	var ldx = lengthdir_x(-1, myangle);
	var ldy = lengthdir_y(-1, myangle);
	var _thisdist = clamp(_dist, 30, 60);
	draw_sprite_ext(spr_yellow_tied_up_rope, 0, x + (20 * ldx), y + (20 * ldy), image_xscale, image_yscale, myangle - 90, c_white, 1);
	draw_sprite_ext(spr_yellow_tied_up_rope, 0, x + (_thisdist * ldx), y + (_thisdist * ldy), image_xscale, image_yscale, myangle - 90, c_white, 1);
}
