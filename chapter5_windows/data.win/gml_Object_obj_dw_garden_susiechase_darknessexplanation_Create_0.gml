timer = 0;
siner = 0;
surf = -4;
con = 0;
dist = 0;
blur = 0;
iconscale = 0;
angle = 0;
iconcol = 0;
spinspeed = 0;
gradsize = 3;
gradopacity = 1;
iconscale = 0;
spinspeed = 0;

constart = function() {
	timer = 0;
	scr_debug_print(con);
	was_dist = dist;
	was_blur = blur;
	was_iconscale = iconscale;
	was_angle = angle;
	was_iconcol = iconcol;
	was_spinspeed = spinspeed;
	was_gradsize = gradsize;
	was_gradopacity = gradopacity;
	was_iconscale = iconscale;
	was_spinspeed = spinspeed;
};

constart();
wascon = 0;
