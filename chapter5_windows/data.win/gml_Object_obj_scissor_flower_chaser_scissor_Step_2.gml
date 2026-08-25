event_inherited();

if (con < 3 || con == 11) {
	with (bullet) {
		x = other.x;
		y = other.y;
		image_xscale = 2;
		image_yscale = 2;
	}
}

if (global.interact != 0 && con == 1)
	image_index = 0;

if (con == -1 || global.interact != 0) {
	bullet.x = -9999;
	bullet_moved = 4;
} else if (bullet_moved > 3 && (place_meeting(x, y, obj_mainchara) || place_meeting(x, y, obj_overworldheart))) {
	bullet.x = -9999;
	bullet_moved = 4;
} else if (bullet_moved > 0) {
	bullet.x = -9999;
	bullet_moved -= 1;
}

if (i_ex(bulletzone)) {
	bulletzone.x = (x + (0.5 * sprite_width)) - (0.5 * bulletzone.sprite_width);
	bulletzone.y = (y + (0.5 * sprite_height)) - (0.5 * bulletzone.sprite_height);

	if ((con >= 3 && con != 11) || !bulletzone_active)
		bulletzone.x = -99999;
}
