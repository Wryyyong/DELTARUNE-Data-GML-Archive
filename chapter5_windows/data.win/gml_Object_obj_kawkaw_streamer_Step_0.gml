x += _h;
y += _v;
_h *= 0.987;
_v = scr_approach(_v, 8, 0.1);

for (var i = max_trail; i > 0; i--) {
	xx[i] = xx[i - 1];
	yy[i] = yy[i - 1];
}

xx[0] = x;
yy[0] = y;
