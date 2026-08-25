image_xscale = (timer / 3) + 1.5;
image_yscale = (timer / 3) + 1.5;

if (timer > 3)
	image_alpha = 0.5;

draw_self();
gpu_set_fog(true, c_white, 0, 1);
draw_self_ext(undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, 1 - (timer / 3));
gpu_set_fog(false, c_white, 0, 1);
