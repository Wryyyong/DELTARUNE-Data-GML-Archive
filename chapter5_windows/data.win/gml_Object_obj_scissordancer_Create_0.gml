image_speed = 0;
sndcon = 0;
sndtimer = 0;
dancetimer = 0 - (instance_number(object_index) * 2);
specturn = 0;
specialtimer = 0;
specialcon = 0;

if (special > 0) {
	if (!i_ex(obj_stage_darkness)) {
		darkness = instance_create_depth(0, 0, 90000, obj_stage_darkness);
		darkness.visible = true;
		darkness.image_alpha = 0.2;
	}

	shadow = instance_create(x, ystart + sprite_height, obj_marker);
	shadow.sprite_index = spr_dropshadow;
	shadow.image_alpha = 0.2;

	with (shadow)
		scr_depth();

	spotlightA = instance_create_depth(xstart + 40, -100, 85000, obj_spotlight);
	spotlightA.target = shadow;
	spotlightA.con = 1;
	spotlightA.size = 20;

	if (image_xscale < 0 && special == 1)
		specialcon = 2;
}

used_specialmod = 0;
used_specialmod2 = 0;
image_xscale = 2;
image_yscale = 2;
global.charinstance[0] = obj_mainchara;
global.charinstance[1] = global.cinstance[0];
global.charinstance[2] = global.cinstance[1];
con = 0;
drawoffscreen = 0;
facing = 0;
dodraw = 1;
specialspritecase = 0;
drawsiner = 0;
encounterable = 0;

if (special == 0) {
	direction = (startdirection * 90) - 90;
	speed = startspeed;
}

bullet = -4;
bullet = instance_create(x, y, obj_overworldbulletparent);

with (bullet) {
	sprite_index = spr_scissordancer_precise;
	active = 1;
	destroyoffscreen = false;
	target = 3;
	damage = 15;
	visible = false;
	image_blend = c_red;
	image_alpha = 1;
	image_xscale = 2;
	image_yscale = 2;
}

myinteract = 0;
lastdir = 0;
init = 0;
