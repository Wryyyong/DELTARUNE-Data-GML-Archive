if (con < 2) {
	shader_replace_simple_set_hook(51);
	image_angle += random_range(-2, 2);
	draw_self_offset(irandom_range(-2, 2), irandom_range(-2, 2));
	shader_replace_simple_reset_hook();
}

if (con == 2) {
	gpu_set_fog(true, c_white, 0, 1);
	draw_self_ext(undefined, undefined, undefined, undefined, 2 + (timer / 4), 2 + (timer / 8), undefined, undefined, 0.3);
	draw_self_ext(undefined, undefined, undefined, undefined, 1 + (timer / 8), 1 + (timer / 8), undefined, undefined, 0.6);
	draw_self_ext(undefined, undefined, undefined, undefined, 2 - (timer / 2), 2 - (timer / 2), undefined, undefined, 1);
	gpu_set_fog(false, c_black, 0, 1);
}
