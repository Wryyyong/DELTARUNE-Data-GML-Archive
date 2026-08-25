draw_self();

if (extra > 0) {
	extra -= 0.2;
} else {
	image_alpha -= 0.05;

	if (image_alpha <= 0)
		instance_destroy();
}

gpu_set_fog(1, c_white, 0, 0);
draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, image_blend, extra);
gpu_set_fog(0, c_white, 0, 0);
timer3++;
image_xscale = 2 + (sin(timer3 * 0.4) * 0.4);
image_yscale = 2 + (sin(timer3 * 0.4) * 0.4);
