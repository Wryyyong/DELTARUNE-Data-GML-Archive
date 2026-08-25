if (con != 10) {
	if (x > xprevious)
		facing = 1;

	if (x < xprevious)
		facing = 0;
}

var xx = x;
var yy = y;

if (con == -1) {
	x += 10;
	y -= 4;
	image_index = 0;
}

var rfacing_off = 76;
var pivot = x + 30;
draw_enemyaura(false, pivot, rfacing_off, false);
x = xx;
y = yy;
