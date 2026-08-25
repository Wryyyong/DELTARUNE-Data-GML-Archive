if (!init) {
	center.x = xstart;
	center.y = ystart;

	if (target != -4) {
		offset.x = (target.x - target.sprite_xoffset) + (target.sprite_width / 2);
		offset.y = (target.y - target.sprite_yoffset) + target.sprite_height;
	}

	init = true;

	if (downward) {
		height += 100;
		riser = (irandom(4) / 2) + 1;
	}
}

if (global.pause_plat)
	exit;

if (target != -4) {
	center.x = target.x;
	center.y = target.y;
}

if (downward)
	distance -= clamp(4 - riser, 0, 1);

x = center.x + offset.x + (sin(siner / 8) * (distance + start_distance));
var _yner = cos(siner / 8);
y = center.y + offset.y + (_yner * (distance + start_distance) * 0.5);

if (downward && (y - height) > (owner.y + 20))
	instance_destroy();

if (lifetime <= 0) {
	image_alpha -= 0.1;

	if (image_alpha <= 0)
		instance_destroy();
} else if (image_alpha < 1) {
	image_alpha = scr_movetowards(image_alpha, 0.5, 0.25);
}

lifetime--;

if (downward) {
	height -= riser;
	riser += remap_clamped(80, 10, 0, 1, height);
} else {
	height += riser;
}
