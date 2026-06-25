event_inherited();
destroyoffscreen = false;
tolerance = 0;
__silhouette = 5450;
active = 1;
image_alpha = 0;
timer = 0;
damage = 18;
target = 3;
performs_culling_checks = true;
cull_buffer_left = -4;
cull_buffer_right = -4;
cull_buffer_top = -4;
cull_buffer_bottom = -4;
cull_buffer = 10;
is_culled = false;
reflection_anchor = y;

if (!instance_exists(obj_culling_manager))
	instance_create(0, 0, obj_culling_manager);

lastx = 0;
timer_inc = 1;
lasty = 0;
pickup_cooldown = 0;
can_drop = true;
reflect_jump_y = 0;
reflection_enabled = false;
idling = false;
dialoguecon = 0;
deposited = false;
override_facing = true;
can_transform = false;
t = 6;

if (fox_index >= 10 && flag >= 0) {
	if (scr_get_bitmask_value(global.flag[flag], fox_index, 1) == 1)
		instance_destroy();
}

on_press = function() {
	if (!held)
		exit;

	if (!can_drop)
		exit;

	if (pickup_cooldown > 0)
		exit;

	if ((global.facing == 2 && scr_trigcheck("no_throw_up")) || (global.facing == 0 && scr_trigcheck("no_throw_down")))
		exit;

	pickup_cooldown = 2;
	t = 0;
	event_user(1);
	idling = 1;
	timer = 0;
	var anchor_x = 0;
	var anchor_y = 0;

	if (global.facing == 1) {
		anchor_x = obj_mainchara.bbox_right + 32;
		anchor_y = obj_mainchara.bbox_bottom - 20;
	}

	if (global.facing == 0) {
		anchor_x = obj_mainchara.x + (0.5 * obj_mainchara.sprite_width);
		anchor_y = obj_mainchara.bbox_bottom + 20;
		depth = obj_mainchara.depth - 20;
	}

	if (global.facing == 3) {
		anchor_x = obj_mainchara.bbox_left - 32;
		anchor_y = obj_mainchara.bbox_bottom - 20;
	}

	if (global.facing == 2) {
		anchor_x = obj_mainchara.x + (0.5 * obj_mainchara.sprite_width);
		anchor_y = obj_mainchara.bbox_bottom - 60;
		depth = obj_mainchara.depth + 20;
	}

	var jump = scr_jump_to_point(anchor_x, anchor_y, 12, 6);
	scr_lerpvar("reflect_jump_y", y - anchor_y, 0, 6);
	reflection_anchor = anchor_y;
	jump.customdepth = 1;
};

image_speed = 0.25;
scr_depth();
tolerance = 32;
camera_lock = false;
camera_lock_xwas = -1;
camera_lock_ywas = -1;

if (is_fox && reveal_fox) {
	sprite_index = spr_dw_garden_fox_run;

	if (pickup_style >= 2)
		sprite_index = spr_rock3d_held;
}
