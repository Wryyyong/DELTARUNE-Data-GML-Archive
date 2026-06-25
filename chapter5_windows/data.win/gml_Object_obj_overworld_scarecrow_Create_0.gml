scr_darksize();
timer = 0;
siner = 0;
con = 0;
image_speed = 0.25;
scr_depth();
facing = 0;
drawaura = true;
auraalph = 1;
fakescale = 2;
animtype = 0;
emarker = -4;
encounterflag = 0;
encounterno = 202;

if (instance_exists(obj_dw_cliff_precipice)) {
	encounterflag = 1475;
	encounterno = 211;
}

if (instance_exists(obj_dw_cliff_shicave)) {
	encounterflag = 1479;
	encounterno = 212;
}

makeidle = function() {
	animtype = 0;
	sprite_index = spr_scarecrow_idle;
	image_speed = 0.25;
	image_index = 0;

	with (obj_lerpvar) {
		if (target == other.id) {
			if (variable_instance_exists(id, "scarecrowspeed"))
				instance_destroy();
		}
	}
};

makescarecrowsad = function() {
	sprite_index = spr_scarecrow_sad;
	image_index = 0;
	image_speed = 0;
	animtype = 0;
};

makescarecrowspeed = function() {
	sprite_index = spr_scarecrow_smear;
	image_index = 0;
	image_speed = 0;
	animtype = 1;
};

if (global.flag[encounterflag] == 1)
	instance_destroy();

_shadowdraw_func = function() {
	if (facing == 0) {
		draw_sprite_ext(sprite_index, image_index, x, y, 2, 2, 0, image_blend, image_alpha);
	} else {
		var rfacing_off = 104;
		draw_sprite_ext(sprite_index, image_index, x + rfacing_off, y, -2, 2, 0, image_blend, image_alpha);
	}
};
