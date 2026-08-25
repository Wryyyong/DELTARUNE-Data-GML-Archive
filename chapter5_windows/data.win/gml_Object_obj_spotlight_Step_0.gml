if (!i_ex(target))
	exit;

depth = target.depth - 50000;

if (!init) {
	if (delay <= 0)
		init = true;

	if (flip)
		center_angle = -15;

	target_sprite = target.sprite_index;

	if (auto_offset) {
		offset.x = (target.sprite_width / 2) - target.sprite_xoffset;
		offset.y = (target.sprite_height / 2) - target.sprite_yoffset;
	}

	if (auto_x)
		x = target.x + offset.x;
}

if (delay > 0) {
	if (!init) {
		init = true;

		for (var i = 0; i <= delay; i++)
			positions[i] = new Vector2(target.x + offset.x, target.y + offset.y);
	}

	direction = point_direction(x, y, positions[posindex].x, positions[posindex].y);
	positions[posindex] = new Vector2(target.x + offset.x, target.y + offset.y);
	posindex++;

	if (posindex > delay)
		posindex = 0;
} else {
	direction = point_direction(x, y, target.x + offset.x, target.y + offset.y);
}

faux_direction = point_direction(x, y, target.x + offset.x, 400 + offset.y);
image_angle = direction - 270;
