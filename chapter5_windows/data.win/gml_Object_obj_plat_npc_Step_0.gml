if (visible_is_active && !visible)
	exit;

if (paused) {
	scr_pause_alarms();
	exit;
}

var pj = press_jump;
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
key_left = key_left_override;
key_right = key_right_override;
press_jump = pj;
onscreen = true;
var _early_cancel = false;
var _FollowObject = -4;

if (state == 1) {
	var _next_marker = -4;
	var _follow = -4;

	if (is_string(followtarget)) {
		with (obj_plat_movemarker) {
			if (extflag == other.followtarget) {
				_follow = id;
				_next_marker = next_extflag;
				break;
			}
		}
	} else if (instance_exists(followtarget)) {
		_follow = followtarget;

		if (followtarget.object_index == obj_plat_movemarker)
			_next_marker = followtarget.next_extflag;
	}

	with (_follow) {
		var _dist = point_distance(x, y, other.x + other.followxoffset, other.y);

		if (_dist <= 60 && _next_marker != "" && _next_marker != -4)
			other.followtarget = _next_marker;
	}

	_FollowObject = _follow;
} else if (state == -1) {
	if (custom_state != undefined)
		custom_state();
}

if (instance_exists(_FollowObject)) {
	var _followX = _FollowObject.x + followxoffset;
	var _followY = _FollowObject.y;

	if (vspeed > -3 && !grounded) {
		var _goto_last_ground = true;
		var _ground = check_if_above_ground();

		if (instance_exists(_ground))
			_goto_last_ground = false;

		if (_goto_last_ground)
			_followX = grounded_lastX;
	}

	var _follow_dist = 10;
	var _keepmoving = 0;
	key_left = false;
	key_right = false;

	if (x > (_followX + _follow_dist))
		key_left = true;

	if (x < (_followX - _follow_dist))
		key_right = true;

	if (state == 1) {
		if (grounded && can_jump) {
			if (y > (_followY + 40) && abs(_followX - x) <= 80)
				press_jump = true;
		}
	}

	if (grounded) {
		if (hspeed > 0 && !collision_line(x, y, x, bbox_bottom + 10, obj_plat_floor, 0, 0) && !collision_line(x, y, x, bbox_bottom + 10, obj_plat_player.ground, 0, 0))
			press_jump = true;

		if (hspeed < 0 && !collision_line(x, y, x, bbox_bottom + 10, obj_plat_floor, 0, 0) && !collision_line(x, y, x, bbox_bottom + 10, obj_plat_player.ground, 0, 0))
			press_jump = true;
	}

	release_jump = 0;

	if (y < _FollowObject.y && vspeed < 0)
		release_jump = 1;
}

var _hspeedmax = hspeed_max;
var _haccel = ground_accel;

if (!grounded)
	_haccel = air_accel;

if (key_left) {
	hspeed -= _haccel;

	if (hspeed <= -_hspeedmax)
		hspeed = -_hspeedmax;

	if (instance_place(x - 1, y, obj_plat_block) && wallcollision) {
		hspeed = 0;
		x = xprevious;
	}
}

if (key_right) {
	hspeed += _haccel;

	if (hspeed >= _hspeedmax)
		hspeed = _hspeedmax;

	if (instance_place(x + 1, y, obj_plat_block) && wallcollision) {
		hspeed = 0;
		x = xprevious;
	}
}

if (physics) {
	var _hdecel = 1;

	if (grounded)
		_hdecel = ground_decel;
	else
		_hdecel = air_decel;

	if ((!key_left && !key_right) || (key_left && key_right))
		hspeed *= _hdecel;
}

if ((press_jump || jumpsquat > 0) && (grounded || (jump_coyote_time > 0 && vspeed > -1)) && can_jump && !instance_place(x, y - 4, obj_plat_block)) {
	jumpsquat = max(jumpsquat + 1, 1);
	press_jump = false;

	if (jumpsquat > jumpsquat_max) {
		jumpsquat = 0;
		climbing = false;
		vspeed = -jumpheight;
		y -= 1;
		jumping = 1;
	}
} else {
	jumpsquat = 0;
}

if (vspeed < 0 && release_jump && jumping) {
	vspeed *= 0.8;
	jumping = 0;
}

if (vspeed > 0)
	jumping = 0;

event_inherited();

if (state == 1)
	reached_target();
