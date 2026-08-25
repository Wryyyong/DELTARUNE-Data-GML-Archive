autoxinc1 += autox1;
autoyinc1 += autoy1;
autoxinc2 += autox2;
autoyinc2 += autoy2;
autoxinc3 += autox3;
autoyinc3 += autoy3;
autoxinc4 += autox4;
autoyinc4 += autoy4;
var cx = camerax();
var cy = cameray();

if (instance_exists(obj_plat_camera)) {
	cx = obj_plat_camera.x - 320;
	cy = obj_plat_camera.y - 240;
}

if (layer1 != -1) {
	x = ((cx + autoxinc1) * ss1) + xstart;
	y = ((cy + autoyinc1) * ssy1) + ystart;
	var newx = round(x);
	var newy = round(y);
	layer_x(layer1, newx);
	layer_y(layer1, newy);
}

if (layer2 != -1) {
	x = ((cx + autoxinc2) * ss2) + xstart;
	y = ((cy + autoyinc2) * ssy2) + ystart;
	var newx = round(x);
	var newy = round(y);
	layer_x(layer2, newx);
	layer_y(layer2, newy);
}

if (layer3 != -1) {
	x = ((cx + autoxinc3) * ss3) + xstart;
	y = ((cy + autoyinc3) * ssy3) + ystart;
	var newx = round(x);
	var newy = round(y);
	layer_x(layer3, newx);
	layer_y(layer3, newy);
}

if (layer4 != -1) {
	x = ((cx + autoxinc4) * ss4) + xstart;
	y = ((cy + autoyinc4) * ssy4) + ystart;
	var newx = round(x);
	var newy = round(y);
	layer_x(layer4, newx);
	layer_y(layer4, newy);
}
