for (var i = 0; i < array_length(bullets); i++) {
	with (bullets[i]) {
		var xdiff = x - lastx;
		var ydiff = y - lasty;
		xoffset += xdiff;
		yoffset += ydiff;

		if (lastx != 0) {
			x = other.x + xoffset;
			y = other.y + yoffset;
		}

		lastx = x;
		lasty = y;
	}
}
