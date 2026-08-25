if (con >= 9) {
	with (obj_plat_camera)
		y = room_height - 240;
}

if (instance_exists(obj_plat_camera))
	layer_y(layid, ((obj_plat_camera.y - room_height) + 240) * 0.4);
