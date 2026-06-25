event_inherited();

if (destroyoffscreen == true) {
	if (is_culled)
		instance_destroy();
}

if (camera_lock) {
	var _cx = camera_get_view_x(view_camera[0]);
	var _cy = camera_get_view_y(view_camera[0]);

	if (camera_lock_xwas == -1) {
		camera_lock_xwas = _cx;
		camera_lock_ywas = _cy;
	}

	if (camera_lock_xwas != _cx || camera_lock_ywas != _cy) {
		x += (_cx - camera_lock_xwas);
		y += (_cy - camera_lock_ywas);
	}

	camera_lock_xwas = _cx;
	camera_lock_ywas = _cy;
}

if (sprite_index == spr_pawbullet)
	image_angle = point_direction(xprevious, yprevious, x, y);
