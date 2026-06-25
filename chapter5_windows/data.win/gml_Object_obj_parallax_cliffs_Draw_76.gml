if (!visible)
	exit;

var cx = 0;
var cy = 0;
struct_layer_count = array_length(struct_bgs);

if (instance_exists(obj_plat_camera)) {
	cx = obj_plat_camera.x - 320;
	cy = obj_plat_camera.y - 240;
} else {
	cx = camerax();
	cy = cameray();
}

var ys = array_get(scr_platswap_yscale(), 0);

if (!global.pause_plat)
	autoscroll_amt += autoscroll_speed;

if (cliff_layer != -1) {
	x = (cx * speedX) + xstart;
	y = (cy * speedY) + ystart;
	var newx = round(x);
	var newy = round(y);
	layer_x(cliff_layer, newx);
	layer_y(cliff_layer, newy);
}

if (has_fountain) {
	fountain.x = cx + 454;
	fountain.y = cy;
}

if (cx != last_camerax) {
	var dashchar = 1660;

	if (!instance_exists(dashchar)) {
		dashchar = 910;

		with (obj_plat_player) {
			if (dashing)
				other.flowerx += (other.flowerspeed * (hspeed / dashspeed) * -other.dash_speed_multiplier);
		}
	} else {
		with (obj_mainchara_dash)
			other.flowerx += (other.flowerspeed * (hspeed / runspeed_max) * -other.dash_speed_multiplier);
	}

	for (var i = 0; i < layercount; i++)
		layers[i].xoffset += (flowerx - last_flowerx) * -(1 - layers[i].xpara);

	var field_layer_count = array_length(struct_bgs);

	for (var i = 0; i < field_layer_count; i++)
		struct_bgs[i].xoffset += (flowerx - last_flowerx) * -(1 - struct_bgs[i].xpara);
}

cx = floor(cx);
cy += ((835 - horizon_offset_default) * ys);

for (var i = 0; i < struct_layer_count; i++) {
	var lay = struct_bgs[i];
	var yoff = (ys * -560) + (-235 + horizon_offset_default);
	var y_orig_offset = (160 + horizon_offset_platswap) * ys;
	var diff = ((cx - last_camerax) * lay.xpara) - (autoscroll_speed * (1 - lay.xpara));
	lay.x += diff;
	lay.x += lay.xoffset;
	lay.xoffset = 0;
	lay.y = floor(cy * lay.ypara) + lay.yorig + (y_orig_offset * (1 - lay.ypara)) + lay.yoffset + yoff;

	if (lay.x < (cx - lay.swidth))
		lay.x += lay.swidth;

	if (lay.x < (cx - lay.swidth))
		lay.x += lay.swidth;

	if (lay.x > cx)
		lay.x -= lay.swidth;

	if (lay.x > cx)
		lay.x -= lay.swidth;
}

for (var i = 0; i < sun_glow_markers_arraysize; i++) {
	var siner = sin((other.timer / 32) + (0.7853981633974483 * i)) * 0.05 * other.suny;
	var siner2 = sin((other.timer / 32) + (1.5707963267948966 * i)) * 0.05;

	with (sun_glow_markers[i]) {
		image_xscale = start_xscale + siner;
		image_yscale = start_yscale + siner;
		image_alpha = (start_alpha + siner2) * other.suny;
	}
}

last_camerax = cx;
last_flowerx = flowerx;
