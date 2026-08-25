image_speed = 0;
sndcon = 0;
sndtimer = 0;
dancetimer = 0 - (instance_number(object_index) * 2);
event_inherited();
image_xscale = 2;
image_yscale = 2;
global.charinstance[0] = obj_mainchara;
global.charinstance[1] = global.cinstance[0];
global.charinstance[2] = global.cinstance[1];
despawn_leniency = 1;
con = 0;
scr_darksize();
xstart = x;
ystart = y;
targets = [366, 281, 378];
_leaf_spawner = -4;
drawoffscreen = 0;
facing = 0;
dodraw = 1;
specialspritecase = 0;
drawsiner = 0;
bulletzone_active = 1;
soundpitch = 1;
encounterable = 0;
specturn = 0;
pickup_cooldown = 0;
idling = false;
lastx = 0;
lasty = 0;

on_press = function() {
	if (!held)
		exit;

	if (pickup_cooldown > 0)
		exit;

	pickup_cooldown = 2;
	event_user(1);
	idling = true;
	var anchor_x = 0;
	var anchor_y = 0;

	if (global.facing == 1) {
		anchor_x = obj_mainchara.bbox_right + 40;
		anchor_y = obj_mainchara.bbox_bottom - 20;
	}

	if (global.facing == 0) {
		anchor_x = obj_mainchara.x + (0.5 * obj_mainchara.sprite_width);
		anchor_y = obj_mainchara.bbox_bottom;
	}

	if (global.facing == 3) {
		anchor_x = obj_mainchara.bbox_left - 40;
		anchor_y = obj_mainchara.bbox_bottom - 20;
	}

	if (global.facing == 2) {
		anchor_x = obj_mainchara.x + (0.5 * obj_mainchara.sprite_width);
		anchor_y = obj_mainchara.bbox_bottom - 60;
	}

	scr_jump_to_point(anchor_x, anchor_y, 12, 6);
};

bullet = -4;
bullet = instance_create(x, y, obj_overworldbulletparent);
bullet_moved = false;

with (bullet) {
	sprite_index = other.sprite_index;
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
timer = 0;
init = 0;
nowdirection = startdirection;
image_angle = 90 * nowdirection;
stepsize = 20;
bulletzone = -4;

if (has_bulletarea) {
	bulletzone = instance_create(x, y, obj_bulletarea);
	bulletzone.image_xscale = 8;
	bulletzone.image_yscale = 8;
}

find_next_position = function(arg0) {
	if (scr_trigcheck_ext("scissorcp", id)) {
		xstart = (floor((x - 20) / 40) * 40) + 20;
		ystart = (floor((y - 20) / 40) * 40) + 20;
		startdirection = 0;
	}

	var found_flower = -4;
	var cx = x;
	var cy = y;
	var fpx = (20 * flower_patch_size) - 25;
	var fpx2 = 2 * fpx;
	var bestdist = 9999999;
	var _pileofflowers = ds_list_create();

	if (arg0 == 0)
		scr_collision_rectangle_list(cx + fpx2, cy - fpx, cx + fpx2 + flower_range, cy + fpx, targets, _pileofflowers);
	else if (arg0 == 1)
		scr_collision_rectangle_list(cx - fpx, cy - fpx2 - flower_range, cx + fpx, cy - fpx2, targets, _pileofflowers);
	else if (arg0 == 2)
		scr_collision_rectangle_list(cx - fpx2 - flower_range, cy - fpx, cx - fpx2, cy + fpx, targets, _pileofflowers);
	else
		scr_collision_rectangle_list(cx - fpx, cy + fpx2, cx + fpx, cy + fpx2 + flower_range, targets, _pileofflowers);

	for (var i = 0; i < ds_list_size(_pileofflowers); i++) {
		var _flower = ds_list_find_value(_pileofflowers, i);

		if (_flower.con >= 1 && (ignore_targetflag || !_flower.is_targeted) && (!variable_instance_exists(_flower, "locked") || !_flower.locked)) {
			var _dist = point_distance(cx, cy, _flower.x, _flower.y);

			if (found_flower == -4 || _dist < bestdist) {
				with (_flower) {
					var overlap = instance_place(x, y, other.object_index);

					if (overlap == -4 || overlap.id == other.id) {
						found_flower = _flower;
						bestdist = _dist;
					}
				}
			}
		}
	}

	ds_list_destroy(_pileofflowers);

	if (found_flower != -4) {
		var dir = 90 * arg0;
		var dirdiff = abs(arg0 - nowdirection);

		if (arg0 == (nowdirection + 1) || arg0 == (nowdirection - 3))
			dirdiff = 3;
		else if (arg0 == (nowdirection - 1) || arg0 == (nowdirection + 3))
			dirdiff = 1;

		found_flower.is_targeted = true;
		nowdirection = arg0;
		con = 11;
		timer = -dirdiff * 5;
		return true;
	}

	return false;
};

emitter = audio_emitter_create();
emitter_pan = 0;
audio_emitter_falloff(emitter, 100, 200, 1);

try_play_sound = function(arg0, arg1, arg2) {
	if (arena_puzzle_index > 0)
		exit;

	if (scr_onscreen(self)) {
		var volume = 0;

		if (instance_number(object_index) == 1) {
			volume = 1;
		} else if (instance_exists(obj_mainchara)) {
			var falloff = clamp01(-1.6 + (point_distance(obj_mainchara.x + 20, obj_mainchara.y + 38, x, y) / 200));
			volume = lerp(1, 0, ease_out_quad(falloff, 0, 1, 1));
		}

		if ((volume * arg1) > 0.05) {
			emitter_pan = (x - (obj_mainchara.x - 20)) / 100;
			audio_emitter_position(emitter, (camerax() + 320) - (500 * emitter_pan), cameray() + 240, 0);
			audio_listener_position(camerax() + 320, cameray() + 240, 0);
			audio_play_sound_on(emitter, arg0, 0, 30, volume * arg1, 0, arg2);
		}
	}
};

turnpitch = 1;
last_x = x;
last_y = y;
target_x = x;
target_y = y;
