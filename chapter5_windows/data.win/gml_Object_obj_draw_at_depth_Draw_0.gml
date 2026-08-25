if (!boss)
	exit;

var _cx = camera_get_view_x(view_camera[0]);
var _cy = camera_get_view_y(view_camera[0]);

with (obj_draw_at_depth)
	draw_surface_part_ext(other.copy_surface, x - _cx, y - _cy, sprite_width, sprite_height, x, y, 1, 1, 16777215, 1);
