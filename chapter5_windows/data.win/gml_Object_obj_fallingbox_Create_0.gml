image_speed = 0;
h_spd = 0;
v_spd = 0;
_v = 0;
_h = 0;
x1 = 0;
x2 = 0;
y1 = 0;
y2 = 0;
_xs = 60;
_ys = 40;
alpha = 0.1;
alpha2 = 1;
move = false;
canmove = true;
mytimer = 0;
maxspd = 6;
splash_ind = 0;
splash_y = 0;
splash_a = 0;
splash_ind2 = 0;
splash_y2 = 0;
splash_a2 = 0;
fade = 0;
wait = 0;
ripple_left = 0;
ripple_right = 0;
ripple_spd = 400;
ripple_l2 = 0;
ripple_r2 = 0;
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
