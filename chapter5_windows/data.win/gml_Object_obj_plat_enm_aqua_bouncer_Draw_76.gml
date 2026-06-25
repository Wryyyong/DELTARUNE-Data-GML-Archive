event_inherited();
var _t = 0.8;
var _sign = sign(image_xscale);
var amp = (8 - squishtimer) / 8;
rem_xscale = image_xscale;
rem_yscale = image_yscale;

if (squishtimer > 0) {
	image_xscale = _sign * (2 + (0.8 * amp * sin(squishtimer * 0.8)));
	image_yscale = 2 + (0.8 * amp * cos(squishtimer * 0.8));
}
