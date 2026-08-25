scr_platswap_init(self, true);

if (big_grass) {
	sprite_index = spr_animated_grass;
	image_speed = 0.25;
} else {
	var sprites = [2322, 5248, 1860];
	image_xscale = 2;
	image_yscale = 2;

	if (flagbit >= 0)
		sprite_index = sprites[flagbit % 3];
}

image_index = irandom(image_number);
image_speed = choose(0.15, 0.18, 0.21, 0.24);
hp = 0.5;
y_ow = y;
y_plat = y;
ignore_yorigin = 0;
floortex = instance_place(x, y, obj_plat_floortex);

if (instance_exists(floortex))
	y_plat = floortex.y - sprite_height;

if (!appear_condition) {
	instance_destroy();
	exit;
}

if (flag > 0) {
	var bust = scr_get_bitmask_value(global.flag[flag], flagbit, 1);

	if (bust)
		instance_destroy();
}
