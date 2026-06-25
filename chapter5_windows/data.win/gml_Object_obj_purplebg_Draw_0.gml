var _i = 0;
var _xx = bg_x;

do {
	draw_sprite_ext(spr_pinkroll_background, 0, camera_get_view_x(view_camera[0]) + _xx, camera_get_view_y(view_camera[0]) + bg_y + 120, 2, 2, 0, c_white, image_alpha);
	_xx += 512;
	_i++;
} until (_xx >= 608);
