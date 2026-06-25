siner = 0;
targetx = 0;
wing_index = 0;
wingtimer = 0;
shot = 0;
xmake = 2;
attacktimer = 0;
attackcon = 0;
shakefactor = 4;
side = 1;
loc_check = 0;
beatcon = 0;
introcon = 0;
introtimer = 0;
iteratetimer = 0;
volleymax = 2;
attackvolley = 1;
shadowy = y + 160;
flyoffset_y = 0;

configure_bullet = function(arg0, arg1, arg2, arg3) {
	with (arg0) {
		sprite_index = spr_starbullet_test;
		image_xscale = 2;
		image_yscale = 2;
		damage = 15;
		active = 1;
		target = 3;
		hspeed = 0;
		scr_lerpvar("hspeed", 0, -6, 20, 3, "in");
		vspeed = 0;
		depth = 1000;
	}
};

scr_platswap_init();
shadow = scr_dark_marker(x, shadowy, sprite_index);

with (shadow) {
	sprite_index = spr_starwalker_wings;
	image_yscale = 0.25;
	image_blend = c_black;
	depth = 600000;
}

depth = shadow.depth;
var target = 1198;

if (!i_ex(target))
	target = 1660;

if (!i_ex(target))
	target = 910;

for (i = 0; i < 6; i += 1) {
	char_xcheck[i] = target.x;
	char_ycheck[i] = target.y;
}

global.charinstance[0] = target;
global.charinstance[1] = global.cinstance[0];
global.charinstance[2] = global.cinstance[1];
