if (is_culled)
	exit;

if (blurry) {
	image_alpha = 0.3;
	var xx = x;
	var yy = y;

	for (var i = 0; i < 2; i++) {
		var blurmod = 4 + (2 * sin((blurtimer / 25) + ((2 * pi) * i)));
		x += (sin((blurtimer / 5) + (pi * i)) * blurmod);
		y += (cos((blurtimer / 5) + (pi * i)) * blurmod);
		draw_self();
		x = xx;
		y = yy;
	}

	image_alpha = 0.5;
}

draw_self();
