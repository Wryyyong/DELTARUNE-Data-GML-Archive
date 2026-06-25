if (init == 0) {
	init = 1;
	startsize = size;
	startwidth = width;
}

t++;

if (invert) {
	size = lerp_out_cubic(max_size, startsize, clamp(t / time, 0, 1));
	width = lerp_out_cubic(2, startwidth, clamp(t / time, 0, 1));
} else {
	size = lerp_out_cubic(startsize, max_size, clamp(t / time, 0, 1));
	width = lerp_out_cubic(startwidth, 2, clamp(t / time, 0, 1));
}

if (t > time)
	instance_destroy();
