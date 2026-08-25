if (!visible)
	exit;

var _cx = 0;
var _cy = 0;

if (instance_exists(obj_plat_camera)) {
	_cx = obj_plat_camera.x - 320;
	_cy = obj_plat_camera.y - 240;
} else {
	_cx = camerax();
	_cy = cameray();
}

_cx += camerax_offset;
_cy += cameray_offset;
var ys = array_get(scr_platswap_yscale(), 0);
var yoff = 0;
var y_orig_offset = 0;

if (instance_exists(obj_parallax_cliffs)) {
	yoff = (ys * -560) + (-235 + obj_parallax_cliffs.horizon_offset_default);
	_cy += ((835 - obj_parallax_cliffs.horizon_offset_default) * ys);
	y_orig_offset = (160 + obj_parallax_cliffs.horizon_offset_platswap) * ys;
} else if (instance_exists(obj_parallax_pillars)) {
	yoff = (ys * -560) + 0;
	_cy += (600 * ys);
	y_orig_offset = 395 * ys;
}

if (!global.pause_plat)
	autoscroll_amt += autoscroll_speed;

var _mix = merge_color(c_white, c_black, 1 - image_alpha);
var layer_count = array_length(layers);
_cx = floor(_cx);

for (var i = 0; i < layer_count; i++) {
	layer_x(layers[i].layerid, ((_cx * layers[i].xpara) + layers[i].xoffset) - (autoscroll_amt * (1 - layers[i].xpara)));
	var mult = 1;
	layer_y(layers[i].layerid, floor(_cy * layers[i].ypara) + layers[i].yorig + (mult * y_orig_offset * (1 - layers[i].ypara)) + layers[i].yoffset + (yoff * mult));
	layer_background_blend(layers[i].bgid, _mix);
}
