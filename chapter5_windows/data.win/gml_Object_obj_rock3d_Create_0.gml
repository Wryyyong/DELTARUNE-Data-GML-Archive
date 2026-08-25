image_xscale = 2;
image_yscale = 2;
hp = 0.5;
y_ow = y;
y_plat = y;
ignore_yorigin = 0;
floortex = instance_place(x, y, obj_plat_floortex);

if (instance_exists(floortex))
	y_plat = floortex.y - sprite_height;

ow_wall = instance_create(bbox_left, bbox_top, obj_solidblock);

with (ow_wall) {
	image_xscale = other.sprite_width / sprite_width;
	image_yscale = other.sprite_height / sprite_height;
	visible = 0;
}
