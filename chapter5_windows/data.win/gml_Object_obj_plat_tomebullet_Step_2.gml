if (global.pause_plat)
	exit;

if (init && irandom_range(0, 10) == 0)
	mystring = chr(65 + irandom_range(0, 25));

with (textmarker) {
	mystring = other.mystring;
	hscale = (other.image_xscale * 2) + (sin(other.drawtimer * 0.23) * 0.2);
	vscale = (other.image_yscale * 2) + (cos(other.drawtimer * 0.23) * 0.2);
	textangle = cos(other.drawtimer * 1.2) * 5;
	x = other.x + random_range(-1, 1);
	y = other.y + random_range(-1, 1);
}

with (textmarkerback) {
	mystring = other.mystring;
	x = other.x + random_range(-4, 4);
	y = other.y + random_range(-4, 4);
	hscale = other.textmarker.hscale + 0.3;
	vscale = other.textmarker.vscale + 0.3;
	textangle = cos(other.drawtimer * 1.85) * 4;

	if (other.con == 1 && (other.timer % 3) == 0) {
		var a = instance_copy(false);

		with (a) {
			depth = other.depth + 60;
			scr_lerpvar("alpha", 0.75, 0, 12);
			scr_doom(self, 12);
		}
	}
}
