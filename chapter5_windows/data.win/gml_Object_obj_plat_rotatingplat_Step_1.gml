var _paused = false;

if (global.pause_plat)
	_paused = true;

if (!_paused) {
	t++;
	x = xstart + (sin(fx * t) * ax);
	y = ystart + (cos(fy * t) * ay);
}
