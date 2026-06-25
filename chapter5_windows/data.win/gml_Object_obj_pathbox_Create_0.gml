image_speed = 0;
h_spd = 0;
v_spd = 0;
_v = 0;
_h = 0;
x1 = 0;
x2 = 0;
y1 = 0;
y2 = 0;
_xs = 75;
_ys = 75;
alpha = 0.1;
alpha2 = 1;
add = 0;
fade = 0;
wait = 0;
ripple_left = 0;
ripple_right = 0;
max_spd = 1;
ripple_spd = 400;
flowers = false;
x_offset = 0;
image_blend = merge_color(c_green, c_lime, 0.5);
c_top = instance_create(x, y, obj_battlesolid);

with (c_top) {
	sprite_index = spr_pixel_2x;
	image_xscale = other._xs;
	visible = false;
}

c_bot = instance_create(x, y, obj_battlesolid);

with (c_bot) {
	sprite_index = spr_pixel_2x;
	image_xscale = other._xs;
	visible = false;
}
