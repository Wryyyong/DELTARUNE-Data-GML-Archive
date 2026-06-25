if (image_index >= 1 && image_index < 2) {
	draw_self();
} else {
	index += 0.16666666666666666;
	draw_sprite_ext(spr_kakaw_idle, index, x, y, 2, 2, 0, c_white, 1);
}

var _t = 1 - abs(1 - tongue);
draw_sprite_part(spr_kawkaw_tongue, 0, 26 - (26 * _t), 30 - (30 * _t), 26 * _t, 30 * _t, (x - (26 * _t)) + 4, (y - (30 * _t)) + 4);
