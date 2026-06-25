depth = 500000;
image_xscale = 2;
image_yscale = 2;
image_speed = 0;
con = 0;
stopcontimer = 0;
kris_dist = 0;
draw_kris = 0;
kris_only = 1;

reset_pos = function() {
	kris_x = x - 24;
	kris_y = y - 80;
	sus_x = x + 24;
	sus_y = y - 64;
	fake_v = 0;
	siner = 0;
	drawpillar = 1;
	pillarsiner = 0;
	pillaralpha = 0;
	pillarscale = 2;
	particletimer = 0;
};

reset_pos();
top = 0;
bottom = 1;
leave_sound = -4;
white_out = scr_marker(0, 0, spr_whitepx);
white_out.image_xscale = room_width;
white_out.image_yscale = room_height;
white_out.image_alpha = 0;
su_actor = -4;
kr_actor = -4;
vol = 1;

if (instance_number(object_index) == 1) {
	toppart = instance_create(x, y, object_index);
	toppart.top = 1;
	toppart.bottom = 0;
	toppart.depth = depth - 5000;
}

stopcon = 0;
