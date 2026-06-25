if (!i_ex(target))
	exit;

if (!legacy_mode) {
	pointX = x + lengthdir_x(20, direction - 180);
	pointY = y + lengthdir_y(20, direction - 180);

	if (auto_floor)
		floor_y = (target.y + target.sprite_height) - target.sprite_yoffset;

	pointA = scr_intercept_x(pointX, pointY, 900, direction - (size / 2), floor_y);
	pointB = scr_intercept_x(pointX, pointY, 900, direction + (size / 2), floor_y);
	depth = 100000 - (floor_y * 10) - 50000;
}
