enum UnknownEnum {
	Value_0,
	Value_16 = 16
}

t = 0;
last_coinsource = 0;
coinpitch = 1;
instance_create(0, 0, obj_plat_actors_renderer);
scr_afterimage_color(3, 3, 0.09, 8388736);
foreground_marker = instance_create(x, y, obj_marker);
dash_position = [];
act_buffer = false;
last_accepted_input_angle = -2;
fall_in_foreground = 0;

attack_override_check = function() {
	return true;
};

force_terminate_attack = false;
grassinit = 0;
use_foreground_marker = false;
act_enabled = true;
keep_act_open_forced = false;
heart_lerp_timer = 0;
static_dash = false;
static_dash_fake_speed = 0;
perma_attack = false;
encumbered_boost = false;
encumbered_count = 0;
animation_override = false;
attack_hitbox = 0;
pre_cutscene_gravity = 0;
was_cutscene = 0;
cutscene = 0;
show_toggles = 0;
accel_name = "default";
wind_jumpheight = false;
roomenterfreezeend = 0;

if (global.interact == 3 && global.entrance > 0 && global.flag[21] <= 0) {
	global.interact = 0;
	global.flag[21] = -10;
	roomenterfreezeend = 1;
}

windloop_sound = -4;
dash_transition_con = 0;
dash_transition_timer = 0;
can_jump = true;
jump_button_forced = false;
windswept = false;
infinite_jumps = false;
event_inherited();
depth = 2000;
entity_gravity = 1.25;
max_fallspeed = 20;
hspeed_max = 9;
air_accel = 2;
air_decel = 0.5;
launched = false;
ground_accel = 2;
ground_decel = 0.65;
accel_mode = 0;
door_direction = 0;
hold_jump = false;
state = 0;
followtarget = -4;
reachedtarget = false;
parry_chain = 0;
parry_timer = 0;
jumpbuffer = 0;
jumpheight = 20;
jump_time = 0;
jump_mintime = 4;
jumping = 0;
jump_coyote_time_max = 4;
jump_coyote_time = 0;
jumpsquat = 0;
jumpsquat_max = 2;
jump_boost = false;
movement_direction = 0;
mount = -4;
shake = 0;
parry = 0;
click_warp = 1;
jumpbutton_hover = false;
max_hovers = 5;
hovers_remaining = max_hovers;
jumphovering = false;
jumphover_meter = 140;
jumphover_max = jumphover_meter;
jumphover_min = 5;
jumphover_time = 0;
jumphover_chargevfx = 0;
jumphover_chargevfx_max = 15;
jumphover_chargevfx_white = 0;
jumphover_chargevfx_whitemax = 20;
hover_movespeed = 6;
jumphover_shiftmode = true;
heart_xoffset = 0;
heart_yoffset = 0;
heart_offset_max = 25;
hover_keeps_momentum = false;
jumphover_iframes_requirement = 10;
attacking = false;
attackbuffer = 0;
attack_press_mode = false;
attack_canceleable = 1;
attackstop_mode = 1;
no_attackstop = true;
attack_buffered = false;
attack_press_buffer = 0;
attack_reversable = true;
climbing = false;
landed = false;
land_anim = false;
turn_anim = false;
runstop_anim = false;
petaldrain = 0;
invincible = false;
invincible_timer = false;
flicker = false;
flicker_timer = 0;
player_visible = true;
shake = 0;
speeds_stored = false;
autodepth = true;
checkpoint_x = x;
checkpoint_y = y - 60;
respawn_leap_enabled = true;
respawn_leap_style = obj_plat_game.respawn_leap_style;
fallen_in_pit = 0;
autorun = false;
autorun_xscale = image_xscale;
autorun_img_freq = 2;
run_zone = false;
bg = 0;

if (instance_exists(obj_backgrounderparent))
	bg = 1;

if (instance_exists(obj_plat_playerheart))
	heart = 698;
else
	heart = instance_create(x, y, obj_plat_playerheart);

heart_mode = 0;
heart_proximity = 240;
outline_alpha = 0;
lightning_alpha = 0;
surf = -1;
surf_scroll = 0;
surf_frame = 0;
surf_framespeed = 1;
hovered = false;
blue_outline = false;
cx = 0;
cy = 0;

with (heart) {
	visible = true;
	image_alpha = 0;
	owner = other.id;
	fixate = true;
	depth = other.depth - 50;
}

sprite_scale = shader_get_uniform(shd_outline, "sprite_size");
tex = sprite_get_texture(sprite_index, image_index);
tex_h = texture_get_texel_height(tex);
tex_w = texture_get_texel_width(tex);
outlineShaderColor = shader_get_uniform(shd_outline, "outlineColor");

set_sprite_simple = function(arg0) {
	sprite_index = arg0;
};

hbx = -4;

generate_hitbox = function(arg0) {
	var _hitbox = instance_create(x, y, obj_plat_slash_hbx);
	_hitbox.owner = id;
	_hitbox.sprite_index = sprite_index;
	_hitbox.image_index = image_index;
	_hitbox.image_xscale = image_xscale;
	_hitbox.image_yscale = image_yscale;

	with (_hitbox) {
		switch (arg0) {
			case 1:
				hitstop = 7;
				break;

			case 2:
				impact_sfx = 371;
				hitstop = 8;
				break;
		}
	}

	lifetime = 3;
	return _hitbox;
};

scr_get_inputs(false);
key_left = false;
key_right = false;
key_up = false;
key_down = false;
press_left = false;
press_right = false;
press_up = false;
press_down = false;
vinput = 0;
hinput = 0;
press_jump = false;
key_jump = false;
press_attack = false;
key_attack = false;

turn = function(arg0) {
	if (arg0)
		key_right_override = true;
	else
		key_left_override = true;

	state = 0;
	scr_delay_var("key_left_override", false, 2);
	scr_delay_var("key_right_override", false, 2);
};

vfx_dust = function(arg0) {
	vfx = scr_vfx_above(5966);
	vfx.y = bbox_bottom;
	vfx.image_xscale *= -1 * arg0;
	vfx.x += 20 * arg0;
	vfx.hspeed += 2 * arg0;
	return vfx;
};

sprite_offset_x = 0;
sprite_offset_y = 0;
forced_anim = false;
anim_delayer = -4;

force_animation = function(arg0, arg1) {
	with (anim_delayer)
		instance_destroy();

	forced_anim = true;
	sprite_offset_x = (0.5 * sprite_get_width(arg0)) - sprite_get_xoffset(arg0);
	sprite_offset_y = ((-0.5 * sprite_get_height(spr_kris_plat_idle)) + sprite_get_height(arg0)) - sprite_get_yoffset(arg0);
	sprite_index = arg0;

	if (is_numeric(arg1) || arg1 == undefined) {
		if (arg1 > 0)
			anim_delayer = scr_delay_var("forced_anim", false, arg1);
	} else {
		anim_delayer = scr_delay_var_until("forced_anim", false, arg1);
	}
};

restore_animation = function() {
	sprite_offset_x = 0;
	sprite_offset_y = 0;

	with (anim_delayer)
		instance_destroy();

	forced_anim = false;
};

hp = 30;
max_hp = hp;
act_button_held = false;
bullet_knockback = 0;
hurt_counter = 0;
hurt = false;
hurt_timer = 0;
hurt_type = 0;
dashing = 0;
dashing_end = 0;
dashspeed = 11;
dashspeed_modified = -1;
dashsign = 0;
target = -4;
damage = 0;
mytarget = -4;
targetmode = false;
time_since_ground = 0;
targetmode_pause_trigger = 0;

get_hurt = function(arg0, arg1, arg2, arg3, arg4 = false) {
	if (!arg4) {
		if (paused || custom_paused)
			exit;

		if (targetmode)
			exit;

		if (dashing)
			arg0 = 0;
	}

	if (!hurt && !invincible && !fallen_in_pit && !i_ex(obj_cutscene_master)) {
		audio_stop_sound(snd_hurt1);
		snd_play(snd_hurt1);

		with (obj_darkcontroller)
			charcon = 1;

		damage = arg3;
		target = 3;

		if (arg4) {
			if (arg3 > 0)
				scr_damage_all_overworld();
		} else {
			scr_damage_all_platmode();
		}

		hurt = arg0 > 0;
		hurt_timer = ceil(arg0);
		hurt_counter++;
		hp -= damage;

		with (heart) {
			hurt = true;
			alarm[0] = arg0 + 30;
			image_speed = 1;
			global.heartx = x - 6 - camerax();
			global.hearty = y - 6 - cameray();
		}

		attacking = false;

		if (hurt && (abs(arg1) > 0 || abs(arg2) > 0)) {
			sprite_index = spr_kris_plat_hurt_air;

			if (bullet_knockback && hurt_type == 0)
				jumphovering = false;

			if (hurt_type == 1)
				jumphovering = false;

			if (!jumphovering) {
				hspeed = arg1;
				vspeed = arg2;

				if (hspeed < -0.1)
					image_xscale = abs(image_xscale);

				if (hspeed > 0.1)
					image_xscale = -abs(image_xscale);

				if (grounded)
					groundedprev = true;

				grounded = false;
				ground = -4;
			}
		}
	}

	if (fall_in_foreground) {
		global.interact = 1;
		scr_lerpvar("image_xscale", image_xscale, image_xscale * 1.5, 24);
		scr_lerpvar("image_yscale", image_yscale, image_yscale * 1.5, 24);

		with (obj_plat_follower) {
			scr_lerpvar("scale_multiplier", 1, 1.5, 24);
			scr_lerpvar("image_yscale", image_yscale, image_yscale * 1.5, 24);
		}

		with (obj_plat_floor)
			mask_index = spr_plat_blankmask;

		snd_play(snd_fall);
	}
};

act_targets_list = ds_list_create();
targetindex = 0;
last_targetindex = 0;
last_index_buffer = 0;
hlit_target = -1;
hlit_name = "";
hlit_desc = "";
hlit_blocked = false;
autostop_when_reached = false;
key_left_override = false;
key_right_override = false;

reached_target = function() {
	if (followtarget == "__nothing")
		exit;

	var _FollowObject = -4;
	reachedtarget = false;

	if (state == 1) {
		with (obj_plat_movemarker) {
			if (extflag == other.followtarget) {
				_FollowObject = self;
				break;
			}
		}
	}

	if (_FollowObject == -4)
		return false;

	var _follow_dist = 10;
	reachedtarget = abs(x - _FollowObject.x) < _follow_dist;

	if (reachedtarget && autostop_when_reached)
		followtarget = "__nothing";

	return reachedtarget;
};

show_tutorial = 0;
image_speed = 0.25;
dogjoke = false;
impacted = 0;
scr_plat_set_group(UnknownEnum.Value_16, 0);

if (i_ex(obj_dw_cliff_shicave)) {
	global.start_in_dashmode = UnknownEnum.Value_0;
	global.plat_hspeed = 0;
	global.plat_vspeed = 0;
	hspeed = 0;
}

if (global.start_in_platmode != 0 && abs(global.start_in_platmode) == 1) {
	image_xscale = 2 * global.start_in_platmode;
	x -= (15 * image_xscale);
}

if (global.start_in_dashmode != UnknownEnum.Value_0) {
	dashing = 1;
	dashsign = global.start_in_dashmode;
	hspeed = dashsign * dashspeed;
	key_left = false;
	key_right = false;
	image_xscale = dashsign * 2;

	if (hspeed > 0)
		key_right = true;
	else
		key_left = true;
}

check_new_gamepad_dir = function(arg0) {
	var current_angle = scr_gamepad_get_left_axis();

	if (current_angle != -1) {
		if (last_accepted_input_angle > -2) {
			if (last_accepted_input_angle == -1) {
				last_accepted_input_angle = current_angle;
				return 6;
			}
		}

		return 0;
	}

	last_accepted_input_angle = -1;
	return arg0;
};

find_best_target = function(arg0) {
	var can_act = [scr_plat_can_act("su"), scr_plat_can_act("ra")];
	var pressdir = (arg0.type - 1) * 90;

	if (arg0.type == 6)
		pressdir = last_accepted_input_angle;

	var result = [];
	var is_on_kris = targetindex == -1;
	var i = ds_list_size(act_targets_list) - 1;

	for (; i >= 0; i--) {
		if (i != targetindex) {
			var o = ds_list_find_value(act_targets_list, i);

			if (o != -4 && instance_exists(o) && o.active) {
				if ((o.char == "all" || o.char == "none" || o.char == "kr" || can_act[o.char == "ra"]) && !o.blocked) {
					var pdir = point_direction(arg0.to.cx, arg0.to.cy, o.cx, o.cy);
					var pdist = point_distance(arg0.to.cx, arg0.to.cy, o.cx, o.cy);
					var is_close = is_on_kris && pdist < 30;
					var ang = abs(angle_difference(pressdir, pdir));
					var new_best = false;

					if (!is_close && pdist < (arg0.bestdist + ((arg0.bestangle - ang) * 2)) && ang < arg0.angle_limit)
						new_best = true;

					if (is_close) {
						var pointx = lengthdir_x(1, pressdir);
						var pointy = lengthdir_y(1, pressdir);
						var pdist2 = point_distance(arg0.to.cx, arg0.to.cy, o.cx + pointx, o.cy + pointy);

						if (pdist < arg0.bestdist || (arg0.best_is_close && pdist2 > pdist))
							new_best = true;
					}

					if (new_best) {
						if (!arg0.best_is_close) {
							arg0.secondbest = arg0.best;
							arg0.secondbesti = arg0.besti;
							arg0.secondbestdist = arg0.bestdist;
							arg0.secondbestangle = arg0.bestangle;
						}

						arg0.best = o;
						arg0.besti = i;
						arg0.bestdist = pdist;
						arg0.bestangle = ang;
						arg0.best_is_close = is_close;
						continue;
					} else if (!is_close && pdist < (arg0.secondbestdist + ((arg0.secondbestangle - ang) * 2)) && ang < 85) {
						arg0.secondbest = o;
						arg0.secondbesti = i;
						arg0.secondbestdist = pdist;
						arg0.secondbestangle = ang;
					}
				}
			} else {
				ds_list_delete(act_targets_list, i);
			}
		}
	}
};
