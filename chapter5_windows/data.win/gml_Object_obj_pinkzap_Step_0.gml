event_inherited();
speed = max(0.1, abs(pattern_speed));
life_time++;
wave_dir += (sign(pattern_speed) * 48);

if (wave_dir >= 360)
	wave_dir -= 360;

if (wave_dir < 0)
	wave_dir += 360;

if (life_time < 30) {
	if (image_alpha < 1)
		image_alpha = clamp(image_alpha + 0.2, 0, 1);
}

if (image_alpha > 1) {
	image_alpha = max(image_alpha - 0.3, 1);
} else if (life_time >= 99999) {
	image_alpha = min(image_alpha, 1);
	image_alpha -= 0.075;

	if (image_alpha <= 0.001)
		instance_destroy();
}
