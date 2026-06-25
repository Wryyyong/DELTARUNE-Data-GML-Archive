if (is_culled)
	exit;

if (draw_style == 1) {
	if (overlapping_platform == -4)
		overlapping_platform = instance_place(x, y, obj_plat_floor);

	var stood_on = -1;

	if (instance_exists(overlapping_platform)) {
		stood_on = scr_plat_standing_on("kr", overlapping_platform);

		if (stood_on)
			stood_on = obj_plat_player.x - overlapping_platform.x;
		else
			stood_on = -1;
	}

	var _maxvalue = ceil(image_xscale);

	for (var i = 0; i < _maxvalue; i++) {
		var frame = 1;

		if (i == 0)
			frame = 0;
		else if (i == (_maxvalue - 1))
			frame = 2;

		if (stood_on >= 0) {
			if (frame == 1)
				frame = 4;

			if ((i * 40) >= (stood_on - 20) && (i * 40) <= (stood_on + 20))
				frame = (frame + 3) % 6;
		} else {
			var t = (current_time * 0.1) + (40 * i * i);

			if ((t % 100) < 50)
				frame = (frame + 3) % 6;
		}

		draw_sprite_ext(sprite_index, frame, x + (40 * i), y, 2, 2, 0, image_blend, image_alpha);
	}

	exit;
}

var wf = undefined;
var xscale = ceil(abs(image_xscale - 1));
var num = xscale + 1;

if (xscale < num_widthframes) {
	wf = widthframes[xscale];
} else {
	wf = [0, 1, 2, 3, 4];

	for (var i = 0; i < (xscale - 8); i++)
		array_push(wf, 4);

	array_push(wf, 5);
	array_push(wf, 6);
	array_push(wf, 7);
	array_push(wf, 8);
	num = array_length(wf);
}

draw_sprite(sprite_index, 0, x, y);

for (var i = 0; i < num; i++)
	draw_sprite_ext(sprite_index, wf[i], x + (i * 40), y, 1, 1, 0, c_white, 1);
