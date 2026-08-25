scr_bullet_init();
grazepoints = 12;

with (obj_growtangle) {
	image_xscale = 2.5;
	image_yscale = 2.5;
}

timer = 0;
line_list = ds_list_create();
counter = 0;
difficulty = 0;

with (instance_create(x, y, obj_blue_guideline)) {
	image_angle = point_direction(x, y, obj_heart.x, obj_heart.y);
	ds_list_add(other.line_list, id);
}
