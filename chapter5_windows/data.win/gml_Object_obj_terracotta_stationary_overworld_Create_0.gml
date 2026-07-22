event_inherited();
__silhouette = 5451;
performs_culling_checks = true;
refl_idx = instance_count;
cull_buffer = 40;
cull_buffer_top = 140;
con = 0;
timer = timer_offset;
init = 0;
reflection_enabled = true;
image_speed = 0;
encounterflag = -1;

if (instance_exists(obj_dw_fcastle_terracotta_encounter))
	encounterflag = 1480;

fake_height = 0;
fake_yspeed = 0;
scr_depth(self, -80 + (refl_idx * 0.001));
image_index = 0;
touchsprite = spr_terracotta_attack_left;
whichmonster = 0;
myencounter = 207;
puzzle_locked = false;
puzzle_mode = 0;

if (instance_exists(obj_dw_fcastle_terracotta_puzzle))
	puzzle_mode = 1;

if (dropflag > 0) {
	if (scr_get_bitmask_value(global.flag[dropflag], dropflagbit, 1) != puzzle_mode) {
		block = -4;
		interact = -4;
		instance_destroy();
		exit;
	}
}

movedir = 0;
falldirection = 0;
invalid_pushes = 0;

on_interact = function() {
	if (puzzle_mode) {
		if (global.facing != 2 || puzzle_locked)
			exit;
	}

	con = 3;
	timer = 0;
	global.interact = 1;
	snd_play(snd_wing, 1, 0.5);
	movedir = global.facing;
};

block = -4;
interact = -4;
sprite_index = spr_terracotta_overworld_attack_noeyes;

if (attack_pattern == -1) {
	sprite_index = spr_terracotta_overworld_attack_nograss;

	if (extflag == "secret_fox")
		sprite_index = spr_terracotta_overworld_attack_fox;

	block = instance_create(bbox_left, bbox_bottom - 20, obj_solidblockDark);
	block.image_xscale = 2;
	block.image_yscale = 0.5;

	if (pushable) {
		interact = instance_create(block.x, block.y, obj_interactable);
		interact.image_xscale = block.image_xscale;
		interact.image_yscale = block.image_yscale;
		interact.sprite_index = block.sprite_index;
		interact.image_alpha = 0;
		interact.on_interact = on_interact;
	}
}

delayedslam = function() {
	if (global.interact == 0) {
		for (var i = 0; i < 5; i++)
			snd_play_delayed(309, 1 + (3 * i), 1 - (0.1 * i), 0.9 - (0.2 * i));

		scr_shakescreen();
	}
};

collision_check = function(arg0, arg1, arg2 = false) {
	if (pushable) {
		var o = instance_place(arg0, arg1, obj_terracotta_stationary_overworld);

		if (o != -4 && o != self)
			return true;

		o = -4;

		if (con != 3) {
			with (block)
				o = instance_place((x + arg0) - other.x, (y + arg1) - other.y, obj_solidblocksized_nodash);
		}

		if (o != -4 && o.id != block.id)
			return true;

		with (block)
			o = instance_place((x + arg0) - other.x, (y + arg1) - other.y, obj_solidblocksized_alt);

		if (o != -4 && o.id != block.id)
			return true;

		with (block)
			o = instance_place((x + arg0) - other.x, (y + arg1) - other.y, obj_solidenemy);

		if (o != -4)
			return true;
	} else {
		return place_meeting(arg0, arg1, obj_solidblocksized_alt) || place_meeting(arg0, arg1, obj_solidenemy) || place_meeting(arg0, arg1, obj_solidblocksized_dash) || place_meeting(arg0, arg1 + 10, obj_terracotta_stationary_overworld) || place_meeting(arg0, arg1 + 10, obj_solidblockDark) || (arg2 && place_meeting(arg0, arg1 - 2, obj_solidblocksized));
	}
};

draw_reflection = function(arg0, arg1, arg2) {
	if (!reflection_enabled)
		exit;

	var xxx = x;
	var yyy = y;
	x -= arg0;
	y = (yyy - arg1) + (fake_height * 4) + 280;
	shader_set_uniform_f(arg2, (yyy - arg1) + (0.5 * sprite_height));
	image_yscale = -image_yscale;
	draw_self();
	image_yscale = -image_yscale;
	x = xxx;
	y = yyy;
};
