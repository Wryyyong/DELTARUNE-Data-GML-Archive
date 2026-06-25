side = nextside;
yy = ((20 * f) + cameray() + yoff) - 30;
yy = round(yy);
var sidemod = 190 * side;

if (side == 1 && (obj_darkcontroller.charcon == 1 || small))
	sidemod = sidemod - 25;

remwritery = (((20 * f) + yoff) - 30) + ((0 + sidemod) * f);
remfacey = ((f * sidemod) + 26) - (20 * side);

with (obj_smallface)
	instance_destroy();
