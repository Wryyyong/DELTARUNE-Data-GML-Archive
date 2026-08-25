floortex = collision_line(x + 2, y, bbox_right - 2, y, obj_plat_floortex_FLOOR, 0, 1);

if (instance_exists(floortex)) {
	floortex_x = floortex.x - x;
	floortex_y = floortex.y - y;
}
