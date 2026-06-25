var xdiff = clamp(x - xprevious, -6, 6);
var ydiff = clamp((y - yprevious) / 2, -6, 6);
stacksize = 14;

for (var i = 0; i < array_length(stack); i++) {
	size[i] = lerp(size[i], 1, 0.5);
	xdist[i] = lerp(xdist[i], xdiff * (0.5 * i), 0.15);
	ydist[i] = lerp(ydist[i], ydiff * (0.5 * i), 0.15);
	var xloc = x - (sprite_get_width(stack[i]) / 2) - xdist[i];
	var yloc = (y - sprite_get_height(stack[i]) - (i * stacksize) - ydist[i]) + abs(xdist[i] / 5);
	draw_sprite_ext(stack[i], 0, xloc, yloc, size[i], size[i], 0, c_white, size[i] * 2 * image_alpha);
}
