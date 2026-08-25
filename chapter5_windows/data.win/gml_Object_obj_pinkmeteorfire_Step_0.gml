var _freeze = false;

if (!_freeze) {
	image_angle += (spin_dir * 30);
	image_xscale -= 0.3;
	image_yscale = image_xscale;

	if (image_xscale <= 0.001)
		instance_destroy();
} else {
	x -= hspeed;
	y -= vspeed;
}
