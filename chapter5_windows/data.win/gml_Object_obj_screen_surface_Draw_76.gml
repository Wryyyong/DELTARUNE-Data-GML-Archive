if (!surface_exists(surf))
	surf = surface_create(640, 480);

cam.x = camera_get_view_x(view_camera[0]);
cam.y = camera_get_view_y(view_camera[0]);
