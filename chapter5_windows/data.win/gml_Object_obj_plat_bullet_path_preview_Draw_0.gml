if (is_onscreen) {
	var alpha = 1 - clamp01((t - (lifetime - 30)) / 30);
	var len = array_length(trailsx);
	var col = 16711680;
	var i = len - 2;

	while (i >= 0) {
		draw_sprite_ext(spr_2pxwhite_origin_leftcenter, 0, trailsx[i], trailsy[i], point_distance(trailsx[i], trailsy[i], trailsx[i + 1], trailsy[i + 1]) * 0.5, 1, point_direction(trailsx[i], trailsy[i], trailsx[i + 1], trailsy[i + 1]), merge_color(c_white, c_blue, i / len), alpha);
		i--;
	}

	if (len > 0)
		draw_sprite_ext(spr_2pxwhite_origin_leftcenter, 0, x, y, point_distance(x, y, trailsx[0], trailsy[0]) * 0.5, 1, point_direction(x, y, trailsx[0], trailsy[0]), c_white, alpha);

	draw_set_alpha(1);
}

exit;
