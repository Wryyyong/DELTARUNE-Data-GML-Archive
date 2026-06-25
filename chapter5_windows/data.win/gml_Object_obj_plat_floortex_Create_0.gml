event_inherited();
depth = 10000000;
yscale_plat = image_yscale * 0.1;
image_speed = 0;
y_ow = y;
y_plat = y;
yscale_plat = 0.1;
yscale_ow = 1;
y_ow_anchor = y;
y_plat_anchor = y;
arrow = -4;
front_x = x;
back_x = x;
front_height = sprite_get_height(sprite_height);
var _wall = collision_line(x + 1, y + 2, (x + sprite_width) - 2, y + 2, obj_plat_block, 0, 0);

if (instance_exists(_wall)) {
	front_height = _wall.sprite_height;
	front_yscale = _wall.image_yscale;
}
