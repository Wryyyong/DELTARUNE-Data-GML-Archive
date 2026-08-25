event_inherited();
windimmune = true;
image_speed = 0;
parallax_depth = 0;
parallax_x = x;
parallax_y = y;
true_image_blend = image_blend;
waiting_initialization = 0;
fog_alpha = 0;
fog_blend = 16777215;

oflash = function(arg0 = 16777215) {
	fog_blend = arg0;
	fog_alpha = 0;
	scr_lerpvar("fog_alpha", 0, 1, 6, 1, "out");
	scr_script_delayed(scr_lerpvar, 7, "fog_alpha", 1, 0, 6, 1, "in");
};

can_jump = false;
sprite_offset_x = 0;
sprite_offset_y = 0;
sprite_image_index = 0;
sprite_draw = sprite_index;

set_sprite_simple = function(arg0, arg1 = false) {
	if (!arg1) {
		sprite_offset_x = 0;
		sprite_offset_y = 0;
		sprite_draw = arg0;
	}

	if (arg0 != spr_idle && arg0 != spr_run && arg0 != spr_halt && arg0 != spr_jump && arg0 != spr_fall && arg0 != spr_turn && arg0 != spr_land) {
		if (!arg1)
			force_animation(arg0);
	} else if (arg1) {
		sprite_draw = arg0;
	}
};

set_sprite = function(arg0) {
	set_sprite_simple(arg0);
	sprite_offset_x = (0.5 * sprite_get_width(arg0)) - sprite_get_xoffset(arg0);
	sprite_offset_y = ((-0.5 * (sprite_height / image_yscale)) + sprite_get_height(arg0)) - sprite_get_yoffset(arg0);
};

set_image_index = function(arg0) {
	sprite_image_index = arg0;
};

release_jump = false;
depth = 2050;
entity_gravity = 1.25;
default_gravity = 1.25;
jumpheight = 20;
land_anim = false;
turn_anim = false;
runstop_anim = false;
air_accel = 1.5;
air_decel = 0.85;
ground_accel = 2;
ground_decel = 0.65;
important = false;
important_blend = 1;
jumping = 0;
jump_coyote_time_max = 4;
jump_coyote_time = 0;
jumpsquat = 0;
jumpsquat_max = 2;
fallen_in_pit = false;
respawn_leap = false;
respawn_leap_wait = 15;
respawn_leap_enabled = 0;
key_left_override = false;
key_right_override = false;
state = 0;
hspeed_max = 9;

turn = function(arg0) {
	var flipped = (sign(image_xscale) < 0 && arg0) || (sign(image_xscale) > 0 && !arg0);

	if (arg0)
		image_xscale = 2;
	else
		image_xscale = -2;

	if (flipped) {
		if (sprite_draw == 8232 || sprite_draw == 2919 || sprite_draw == 7992)
			x -= (10 * image_xscale);
	}
};

force_jump = function() {
	press_jump = true;
};

character = 1;
name = "???";
forced_anim = false;
anim_delayer = -4;

force_animation = function(arg0, arg1) {
	with (anim_delayer)
		instance_destroy();

	forced_anim = true;
	sprite_offset_x = (0.5 * sprite_get_width(arg0)) - sprite_get_xoffset(arg0);
	sprite_offset_y = ((-0.5 * (sprite_height / image_yscale)) + sprite_get_height(arg0)) - sprite_get_yoffset(arg0);
	sprite_draw = arg0;

	if (is_numeric(arg1) || arg1 == undefined) {
		if (arg1 > 0)
			anim_delayer = scr_delay_var("forced_anim", false, arg1);
	} else {
		anim_delayer = scr_delay_var_until("forced_anim", false, arg1);
	}
};

restore_animation = function() {
	with (anim_delayer)
		instance_destroy();

	forced_anim = false;
};

custom_state = undefined;
custom_waiter = undefined;

custom_behaviour = function(arg0, arg1, arg2) {
	restore_default_behavior(true);
	caterpillarmode = false;
	custom_state = arg0;
	state = -1;

	if (arg2 == undefined)
		arg2 = restore_default_behavior;

	if (is_numeric(arg1) || arg1 == undefined) {
		if (arg1 > 0)
			custom_waiter = scr_script_delayed(arg2, arg1);
	} else {
		custom_waiter = scr_script_delayed_until(arg2, arg1);
	}
};

restore_default_behavior = function(arg0) {
	with (custom_waiter)
		instance_destroy();

	if (image_speed == 0)
		image_speed = 0.25;

	important = true;
	grounded = true;
	physics = true;
	reachedtarget = false;
	gravity = default_gravity;
	depth = defaultdepth;
	jumpsquat = 0;
	jumping = 0;
	state = 0;

	if (!arg0)
		restore_animation();
};

get_preset = function(arg0) {
	character = arg0;

	switch (arg0) {
		case 0:
			name = "kris";
			spr_idle = 8232;
			spr_run = 6643;
			spr_halt = 7242;
			spr_turn = 2031;
			spr_jump = 6249;
			spr_fall = 5679;
			spr_land = 266;
			set_sprite(8232);
			jumpheight = 21;
			break;

		case 1:
			name = "susie";
			spr_idle = 8058;
			spr_run = 1191;
			spr_halt = 8258;
			spr_turn = 1609;
			spr_jump = 7026;
			spr_fall = 6017;
			spr_land = 1186;

			if (scr_use_unhappy_sprites()) {
				spr_idle = 4958;
				spr_run = 2121;
				spr_halt = 7652;
			}

			set_sprite(spr_idle);
			jumpheight = 21;
			break;

		case 2:
			name = "ralsei";
			spr_idle = 4382;
			spr_run = 3905;
			spr_halt = 4792;
			spr_turn = 8370;
			spr_jump = 7448;
			spr_fall = 6473;
			spr_land = 6359;

			if (scr_flag_get(1311) == 1) {
				spr_run = 6967;
				spr_halt = 5555;
				spr_turn = 7564;
				spr_jump = 316;
				spr_fall = 5582;
				spr_land = 1577;
			}

			if (scr_use_unhappy_sprites())
				spr_idle = 6157;

			set_sprite(spr_idle);
			jumpheight = 20.5;
			entity_gravity = 1.1;
			default_gravity = entity_gravity;
			hspeed_max = 8;
			depth += 50;
			break;
	}
};

get_preset(1);
scr_get_inputs(false);
defaultdepth = depth;
image_speed = 0.25;

deactivate = function() {
	restore_default_behavior();
	restore_animation();

	with (back_marker)
		instance_destroy();

	instance_destroy(self);
};

hspeedprev = 0;
reachedtarget = false;
followtarget = "__nothing";
followxoffset = 0;
followyoffset = 0;
autostop_when_reached = true;
reach_timeout = 180;
reach_timeout_timer = 0;

reached_target = function() {
	if (followtarget == "__nothing")
		exit;

	var _FollowObject = -4;

	if (state == 1) {
		if (is_string(followtarget)) {
			with (obj_plat_movemarker) {
				if (extflag == other.followtarget) {
					_FollowObject = self;
					break;
				}
			}
		} else if (instance_exists(followtarget)) {
			_FollowObject = followtarget;
		}
	}

	reachedtarget = false;

	if (_FollowObject == -4)
		return false;

	var _follow_dist = 10;
	reach_timeout_timer++;
	var reached = abs(x - (_FollowObject.x + followxoffset)) < _follow_dist || reach_timeout_timer >= reach_timeout;

	if (!autostop_when_reached) {
		reachedtarget = reached;
	} else {
		if (reached) {
			hspeed = 0;
			x -= (x - (_FollowObject.x + followxoffset));
		}

		reachedtarget = reached && abs(x - (_FollowObject.x + followxoffset)) < 1;

		if (reachedtarget)
			followtarget = "__nothing";
	}

	if (reachedtarget)
		followxoffset = 0;

	return reachedtarget;
};

shakex = 0;
shakey = 0;
shakeamt = 0;
shaketimer = 0;
shaketype = 0;
shaketime = 0;

draw_reflection = function(arg0, arg1, arg2) {
	var xxx = x;
	var yyy = y;
	var hei = sprite_get_height(sprite_draw) * image_yscale;
	x -= arg0;
	y = (((y - arg1) + hei) - (sprite_offset_y * image_yscale)) + 40;
	shader_set_uniform_f(arg2, (yyy - arg1) + (20 * image_yscale));
	draw_sprite_ext(sprite_draw, sprite_image_index % sprite_get_number(sprite_draw), (x + shakex) - (sprite_offset_x * image_xscale), y - shakey, image_xscale, -image_yscale, image_angle, image_blend, image_alpha);
	x = xxx;
	y = yyy;
	return [0, hei - 40];
};
