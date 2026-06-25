if (instance_number(obj_dw_transition) > 1)
	instance_destroy();

scr_setparty(1, 1, 0);
depth = 100;
con = 16;
timer = 0;
index = 0;
sus_v = 0;
sus_f = 0;
dz = 1 + global.darkzone;
kris_x = 134 + camerax();
kris_y = 94 + cameray();
sus_x = 147.5;
sus_y = 86 + cameray();
sus_draw = 1;
sus_sprite = 0;
sus_index = 0;
kris_only = 0;
finaly = 114;
image_alpha = 0.9;
linecon = 0;
linetimer = 0;
rect_draw = 0;
fake_screenshake = 0;
fake_shakeamount = 0;
rx1 = 138;
ry1 = 64;
rx2 = 182;
ry2 = 118;
quick_mode = 0;
soundtimer = 0;
soundcon = 0;
linesfxtimer = 0;
nextroom = 53;
skiprunback = 0;
char_alpha = 1;

if (room == room_town_north) {
	char_alpha = 0;
	scr_script_delayed(scr_lerpvar, 40, "char_alpha", 0, 1, 30);
}

border_fade = false;
blackall = scr_dark_marker(-10, -10, spr_pixel_white);
blackall.image_xscale = 999;
blackall.image_yscale = 999;
blackall.depth = -100;
blackall.image_blend = c_black;
blackall.image_alpha = 0;

with (blackall)
	scr_lerpvar("image_alpha", 1, 0, 120);
