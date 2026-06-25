var _cx = camerax();
var _cy = cameray();

if (zurasucon == 1) {
	if (i_ex(mywriter)) {
		remwriterx = mywriter.writingx - _cx;
		remwritery = mywriter.writingy - _cy;
	}

	zurasucon = 2;
}

if (zurasucon >= 1 && remfacex == 0) {
	if (global.fc != 0) {
		remfacex = obj_face.x - _cx;
		remfacey = obj_face.y - _cy;
	}
}

yy = ((20 * f) + _cy + yoff) - 20;
yy = round(yy);
var sidemod = 190 * side;

if (small)
	sidemod += (25 * side);

var charcon_triggered = (small && obj_darkcontroller.charcon == 1) && side == 1;

if (charcon_triggered)
	sidemod = sidemod - 25;

var rwy = remwritery;
remwritery = (((20 * f) + yoff) - 30) + ((0 + sidemod) * f);
remfacey = ((f * sidemod) + 6) - (10 * side);

if (small && side == 1) {
	if (charcon_triggered) {
		remfacey -= 50;
	} else {
		remfacey -= 50;
		remwritery -= 50;
	}
}

if (side == 1 && !small && obj_darkcontroller.charcon == 1) {
	remfacey -= 50;
	remwritery -= 50;
}

if (instance_exists(obj_plat_camera)) {
	_cx = obj_plat_camera.x - 320;
	_cy = obj_plat_camera.y - 240;
}

if (instance_exists(mywriter) && remwritery != (mywriter.writingy - _cy)) {
	mywriter.writingy = remwritery + _cy;

	if (global.fc != 0) {
		obj_face.f = 2;
		obj_face.y = (_cy + yoff + (f * sidemod) + 6) - (10 * side);

		if (small && charcon_triggered)
			obj_face.y -= 40;
	}
}
