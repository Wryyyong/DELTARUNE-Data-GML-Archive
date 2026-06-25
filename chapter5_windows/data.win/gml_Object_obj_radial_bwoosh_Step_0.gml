if (init == 0) {
	init = 1;
	sizestart = size;
	widthstart = width;
}

t++;
size = lerp_out_cubic(sizestart, max_size, clamp(t / time, 0, 1));
width = lerp_out_cubic(widthstart, 0, clamp(t / time, 0, 1));
g = lerp_out_cubic(1, 255, clamp(t / time, 0, 1));
b = lerp_out_cubic(1, 255, clamp(t / time, 0, 1));

if (t > time)
	instance_destroy();
