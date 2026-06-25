if (is_culled)
	exit;

var maxval = min(render_limit, nodecount - 1);

for (var i = 0; i < maxval; i++) {
	var alpha = image_alpha;
	var _ii = i * 4;

	if (ropefade)
		alpha = ((i + 1) / maxval) * image_alpha;

	draw_sprite_ext(spr_2pxwhite_origin_leftcenter, 0, nodes[_ii], nodes[_ii + 1], point_distance(nodes[_ii], nodes[_ii + 1], nodes[_ii + 4], nodes[_ii + 5]) * 0.5, 1, point_direction(nodes[_ii], nodes[_ii + 1], nodes[_ii + 4], nodes[_ii + 5]), ropecolor, alpha);
}
