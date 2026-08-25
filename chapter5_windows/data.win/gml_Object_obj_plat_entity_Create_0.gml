enum UnknownEnum {
	Value_3 = 3
}

event_inherited();
physics = 1;
is_entity = 1;
entity_gravity = 0.5;
ground = -4;
grounded = 0;
groundedprev = 0;
landspd = 0;
wallhitspd = 0;
max_fallspeed = 15;
force_yplat = false;
ignore_barriers = false;
image_xscale = sign(image_xscale) * 2;
image_yscale = 2;
windimmune = 0;
visible_is_active = false;

set_bbox_relative = function() {
	mask_width = sprite_width;
	mask_height = sprite_height;
	bbox_top_r = y - bbox_top;
	bbox_bottom_r = bbox_bottom - y;
};

set_bbox_relative();
__checklist = ds_list_create();
wallcollision = true;
floorY = 0;
show_slope_angle = 0;
climbing = 0;
fallen_in_pit = 0;
checkpoint_x = x;
checkpoint_y = y;
grounded_lastX = x;
flash_white = 0;
shake = 0;
shake_angle = 0;
moved_by_platform = 0;
is_slope = 0;
rideable = 0;
can_ride_entities = 0;
moving_platform = 0;
conveyor_hspeed = 0;
quicksand = 0;
enable_unstuck_failsafe = 1;
stuck_time = 0;
open_x = x;
open_y = y;
var i = 0;

repeat (5) {
	slopecheck[i] = 0;
	i++;
}

paused_spd = 0;
paused_dir = 0;
paused_spr = 0;
paused_img = 0;
paused_imgspd = 1;
paused = 0;
hitstop = -1;
attacking = 0;

do_hitstop = function(arg0) {
};

lerpinst[0] = -4;
doom_obj = -4;
__storeddepth = 100000 - ((y * 10) + (sprite_height * 10));

check_if_above_ground = function() {
	var _dist = 40;

	repeat (15) {
		var _ground = instance_place(x, y + _dist, obj_plat_floor);

		if (instance_exists(_ground))
			return _ground;

		_dist += 40;
	}

	return -4;
};

dif_type = 1;
scr_plat_set_difference();
scr_plat_set_group(UnknownEnum.Value_3, true);
custom_paused = false;
on_pause = scr_pause_plat_entity;
on_unpause = scr_unpause_plat_entity;
