depth = 500000;

if (instance_exists(obj_dw_transition)) {
	instance_destroy();
	exit;
}

image_xscale = 2.4;
image_yscale = 2;
con = 0;
image_speed = 0;
kris_dist = 0;
draw_kris = 0;
kris_only = 0;
kris_x = x - 60;
kris_y = y - 90;
sus_x = x + 12;
sus_y = y - 94;
duration = 8;
nextroom = 20;
fake_v2 = 0;
fake_v = 0;
siner = 0;
drawpillar = 1;
pillarsiner = 0;
pillaralpha = 0;
pillarscale = 2.4;
particletimer = 0;
top = 0;
bottom = 1;

if (instance_number(object_index) == 1) {
	toppart = instance_create(x, y, object_index);
	toppart.top = 1;
	toppart.bottom = 0;
	toppart.depth = 96480;
}

stopcon = 0;

if (global.plot == 16 && global.chapter == 2)
	stopcon = 1;

border_show = false;
