event_inherited();
life_time++;
var i = 0;

repeat (2) {
	angle[i] = scr_wrap(angle[i] + angle_speed[i], 0, 360);
	i++;
}

if (life_time < 30) {
	image_alpha = clamp(image_alpha + 0.2, 0, 1);
} else if (life_time >= 300) {
	image_alpha -= 0.075;

	if (image_alpha <= 0.001)
		instance_destroy();
}
