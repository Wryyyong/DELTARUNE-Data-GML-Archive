con = 0;
timer = 0;
mytrig = instance_create(0, 0, obj_trigger_interact);
init = 0;

with (mytrig) {
	sprite_index = other.sprite_index;
	image_xscale = 2;
	image_yscale = 2;
	face0allowed = false;
	face1allowed = true;
	face2allowed = true;
	face3allowed = true;
}

block = instance_create(x, y, obj_solidblocksized);

with (block) {
	image_xscale = 2;
	image_yscale = 1;
}

scr_depth();
mysurf = -4;
dbuff = 0;
ubuff = 0;
lbuff = 0;
rbuff = 0;
mrate = 5;
btimer = 0;
bmax = 10;
ctimer = 0;
cmax = 10;

letGo = function(arg0 = true) {
	if (arg0) {
		with (obj_shadowplatformController) {
			camreset = true;
			camfocus = false;
			using = -1;
		}

		snd_play(snd_wing);
		global.interact = 0;
		global.facing = 0;
	}

	with (mytrig)
		myinteract = 0;

	with (obj_shadowplatformController)
		updateBitmask();

	con = 0;
};

reset_all = function() {
	with (obj_shadowplatformController) {
		resetcon = 1;
		resettimer = 0;
	}

	ctimer = 0;
};

updatesurf = function() {
	surface_set_target(mysurf);
	draw_clear_alpha(c_black, 0);
	var col = 16777215;
	gpu_set_fog(true, col, 0, 0);
	var angle = 0;
	draw_sprite_ext(platform, 0, surfsize / 2, surfsize / 2, 1 / surfscale, 1 / surfscale, angle, c_white, 1);
	gpu_set_fog(false, c_white, 0, 0);
	surface_reset_target();
};
