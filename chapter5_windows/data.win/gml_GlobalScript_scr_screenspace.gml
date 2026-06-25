function screenx(arg0 = x) {
	return arg0 - camera_get_view_x(view_camera[0]);
}

function screeny(arg0 = y) {
	return arg0 - camera_get_view_y(view_camera[0]);
}

function cache_cameraxy() {
	if (!v_ex("camera_time") || camera_time != current_time) {
		camera_time = current_time;
		camera_x = camerax();
		camera_y = cameray();
	}
}

function draw_self_screenspace() {
	draw_sprite_ext(sprite_index, image_index, screenx(), screeny(), image_xscale, image_yscale, image_angle, image_blend, image_alpha);
}

function draw_self_screenspace_offset(arg0, arg1) {
	draw_sprite_ext(sprite_index, image_index, screenx() + arg0, screeny() + arg1, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
}

function draw_self_surfacespace(arg0, arg1) {
	draw_sprite_ext(sprite_index, image_index, x - arg0, y - arg1, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
}

function screenx_ext(arg0 = camerax(), arg1 = x) {
	return arg1 - arg0;
}

function screeny_ext(arg0 = cameray(), arg1 = y) {
	return arg1 - arg0;
}
