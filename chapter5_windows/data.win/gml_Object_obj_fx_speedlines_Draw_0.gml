var _cx = camera_get_view_x(view_camera[0]);
var _cy = camera_get_view_y(view_camera[0]);

if (offsetx || offsety) {
	if (offsetx)
		xoff = x - _cx;

	if (offsety)
		yoff = y - cameray();

	offsetx = false;
	offsety = false;
}

if (flashframe)
	depth = -1000;

draw_sprite_ext(sprite_index, 0, _cx + (camerawidth() / 2), _cy + (cameraheight() / 2), flipB * 2, flipA * 2, image_angle, flashframe ? c_gray : c_white, image_alpha);
draw_sprite_ext(sprite_index, 1, _cx + (camerawidth() / 2), _cy + (cameraheight() / 2), flipA * 2, flipB * 2, -image_angle, #8EAAEA, image_alpha);

if (flipA == flipB) {
	flipA *= -1;
} else {
	flipB *= -1;
	image_angle += 90;
}

if (flashframe)
	instance_destroy();
