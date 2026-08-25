event_inherited();

for (i = 0; i < ds_list_size(triangles); i++) {
	with (ds_list_find_value(triangles, i)) {
		x = other.x + lengthdir_x(offset, image_angle);
		y = other.y + lengthdir_y(offset, image_angle);
	}
}
