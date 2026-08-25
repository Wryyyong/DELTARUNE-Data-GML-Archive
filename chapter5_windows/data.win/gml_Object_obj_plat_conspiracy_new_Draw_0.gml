if (is_culled)
	exit;

event_inherited();

if (broken)
	exit;

if (spin_cooldown > 0)
	spin_cooldown--;

if (spin_cooldown == 0)
	image_speed = 0.2;

anim_timer += image_speed;
image_index = sin(anim_timer * 0.2) * sprite_get_number(sprite_index) * 0.5;
var steplen = 0;
var maxval = nodecount - 2;
var size = sprite_height;

if (instance_exists(obj_ch5_DWCR_documents)) {
	for (var i = maxval; i >= 0; i--) {
		var _ii = i * 4;
		var alph = 1;
		var x1 = nodes[_ii] - 1;
		var y1 = nodes[_ii + 1] - 5;
		var x2 = nodes[_ii + 4] - 1;
		var y2 = nodes[_ii + 5] - 5;
		var angle = point_direction(x1, y1, x2, y2);
		var dist = point_distance(x1, y1, x2, y2);
		size -= dist;
		var xx = x1 + lengthdir_x(0.5 * sprite_width, angle - 90);
		var yy = y1 + lengthdir_y(0.5 * sprite_width, angle - 90);
		var yscale = dist / 5;
		draw_sprite_general(sprite_index, image_index, 0, size / yscale, sprite_width / image_xscale, dist - 1, xx, yy, image_xscale, yscale, angle + 90, image_blend, image_blend, image_blend, image_blend, alph);

		if (size <= 0)
			exit;
	}
} else {
	var yy = y;
	x -= 1;
	y = nodes[max(0, ((maxval - 4) * 4) + 1)];
	draw_self();
	x += 1;
	y = yy;
}
