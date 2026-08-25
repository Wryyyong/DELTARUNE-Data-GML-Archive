if (init == 0) {
	if (random_image) {
		image_speed = 0;
		image_index = irandom(image_number - 1);
	}

	init = 1;
}

if (hurt_delay > 0)
	hurt_delay--;

if (speed_animate > 0)
	image_speed = clamp01(speed / speed_animate);

if (rotation != 0 && global.pause_plat == 0)
	image_angle += rotation;

if (dir_rotation != 0)
	direction += rotation;

if (destroyoffscreen && (x < (camerax() - 50) || x > (camerax() + 680) || y < (cameray() - 50) || y > (cameray() + 510))) {
	instance_destroy();
} else if (lifetime > 0) {
	lifetime--;

	if (lifetime <= 0)
		instance_destroy();
	else if (fadeondeath && lifetime < 10)
		image_alpha = lifetime / 10;
}
