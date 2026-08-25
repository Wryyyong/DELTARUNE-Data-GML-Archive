event_inherited();
speed = scr_approach(speed, 2, 0.5);
image_xscale = scr_approach(image_xscale, 3, 0.018);
image_yscale = image_xscale;
life_time++;

if (life_time >= 150 || scr_get_box(3) < y) {
	image_alpha -= 0.1;

	if (image_alpha <= 0)
		instance_destroy();
}
