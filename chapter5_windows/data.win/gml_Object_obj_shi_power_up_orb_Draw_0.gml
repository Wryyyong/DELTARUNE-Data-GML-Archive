if (parenttarget != -1 && !i_ex(parenttarget)) {
	instance_destroy();
	exit;
}

if (parenttarget != -1 && i_ex(parenttarget)) {
	xstart = parenttarget.x;
	ystart = parenttarget.y;
}

if (init == 0) {
	init = 1;

	if (thin)
		lifetime /= 2;

	if (track_target != -4) {
		xstart = 0;
		ystart = 0;
	}

	var _distance = random_range(50, 90);
	xx = xstart + lengthdir_x(_distance, direction);
	x = xx;
	yy = ystart + lengthdir_y(_distance, direction);
	y = yy;
}

if (track_target != -4) {
	xoff = track_target.x;
	yoff = track_target.y;
}

timer++;

if (timer > lifetime) {
	instance_destroy();
	exit;
}

var _progress = timer / lifetime;
image_alpha = 0.3;
image_blend = c_gray;
image_yscale = 0.25;
image_xscale = 0.75;
image_angle = direction;
draw_self();
x = lerp(xx, xstart, scr_ease_in(_progress, 2)) + xoff;
y = lerp(yy, ystart, scr_ease_in(_progress, 2)) + yoff;
