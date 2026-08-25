var _dirfill = (1 - pattern_time) * 360;
var _dir = 0;
var i = 0;

do {
	var _dir_rand = -1 + irandom(2);
	draw_sprite_ext(sprite_index, floor(array_frame[i]), x + lengthdir_x((radius - image_xscale) + (irandom(2) * image_xscale), (90 - _dir) + _dir_rand), y + lengthdir_y((radius - image_yscale) + (irandom(2) * image_yscale), (90 - _dir) + _dir_rand), image_xscale, image_yscale, -_dir + _dir_rand, image_blend, clamp(0.2 + (0.4 * (1 - pattern_time)), 0, 1));
	_dir += dir_add;
	i++;
} until (_dir >= _dirfill || _dir >= 360);

draw_sprite_ext(sprite_index, -1, x + lengthdir_x(radius, 90 - _dirfill), y + lengthdir_y(radius, 90 - _dirfill), image_xscale, image_yscale, -_dirfill, image_blend, clamp(0.2 + (0.4 * (1 - pattern_time)), 0, 1));
