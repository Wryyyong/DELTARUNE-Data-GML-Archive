image_xscale = 2 * sign(image_xscale);
image_yscale = 2;
hp = 0.5;
y_ow = y;
y_plat = y;
ignore_yorigin = 0;
floortex = instance_place(x, y, obj_plat_floortex);

if (instance_exists(floortex))
	y_plat = floortex.y - sprite_height;
