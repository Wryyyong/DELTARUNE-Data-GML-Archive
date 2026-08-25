var squish = 0.5;
var colortransitionrate = 0.05;

if (mode == 0) {
	colorrate = lerp(colorrate, 1, colortransitionrate);
	draw_set_color(merge_color(c_white, c_blue, colorrate));
	draw_set_alpha(r1a);
	d_ellipse(x - r1, y - (r1 * squish), x + r1, y + (r1 * squish), 1);
	draw_set_alpha(r2a);
	d_ellipse(x - r2, y - (r2 * squish), x + r2, y + (r2 * squish), 1);
	draw_set_alpha(r3a);
	d_ellipse(x - r3, y - (r3 * squish), x + r3, y + (r3 * squish), 1);
	r1 += 0.25;
	r2 += 0.65;
	r3 += 1;
	r1a = lerp(r1a, -0.01, 0.05);
	r2a = lerp(r2a, -0.01, 0.05);
	r3a = lerp(r3a, -0.01, 0.05);
}

if (mode == 1) {
	var expandrate = 2;
	var faderate = 0.1;
	var delayrate = 5;
	timer++;
	draw_set_color(merge_color(c_white, c_blue, colorrate1));
	draw_set_alpha(r1a);
	r1 += expandrate;
	r1a = lerp(r1a, -0.01, faderate);
	colorrate1 = lerp(colorrate1, 1, colortransitionrate);
	d_ellipse(x - r1, y - (r1 * squish), x + r1, y + (r1 * squish), 1);
	draw_set_alpha(r2a);

	if (timer > delayrate) {
		colorrate2 = lerp(colorrate2, 1, colortransitionrate);
		draw_set_color(merge_color(c_white, c_blue, colorrate2));
		r2 += expandrate;
		r2a = lerp(r2a, -0.01, faderate);
		d_ellipse(x - r2, y - (r2 * squish), x + r2, y + (r2 * squish), 1);
	}

	draw_set_alpha(r3a);

	if (timer > (delayrate * 2)) {
		colorrate3 = lerp(colorrate3, 1, colortransitionrate);
		draw_set_color(merge_color(c_white, c_blue, colorrate3));
		r3 += expandrate;
		r3a = lerp(r3a, -0.01, faderate);
		d_ellipse(x - r3, y - (r3 * squish), x + r3, y + (r3 * squish), 1);
	}
}

draw_set_color(c_white);
draw_set_alpha(1);

if ((r1a + r2a + r3a) < 0)
	instance_destroy();
