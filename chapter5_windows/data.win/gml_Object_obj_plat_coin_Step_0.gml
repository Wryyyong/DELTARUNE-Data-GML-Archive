event_inherited();

if (!init) {
	init = 1;
	scr_plat_depthcast();

	if (coinvalue == 5)
		sprite_index = spr_plat_coin_large;

	if (is_pink)
		make_pink();

	if (coinvalue == 5)
		color = merge_color(c_orange, c_yellow, 0.25);

	if (is_pink)
		color = c_fuchsia;

	paused_spr = sprite_index;
	afterimage_particle_system.shader = 1;
	afterimage_particle_system.skip_fusuma = 1;
	afterimage_particle_system.blend_mode = 1;
	afterimage_particle_system.default_particle_data.fadeout_speed = 0.05;
	afterimage_particle_system.default_particle_data.sprite_index = sprite_index;
	afterimage_particle_system.default_particle_data.image_alpha = 0.3;
	afterimage_particle_system.image_blend = color;

	afterimage_particle_system.particle_step_func = function(arg0) {
		if (arg0.custom_data == 1) {
			arg0.image_xscale += 0.3;
			arg0.image_yscale += 0.3;
		}
	};
}

if (global.pause_plat)
	exit;

if (!visible)
	exit;

afterimage_particle_system.depth = depth + 1;

if (is_culled && !physics && !homing_on_player)
	exit;

var target = 910;

with (obj_plat_npc) {
	if (name == "kris" && visible)
		target = id;
}

if (instance_exists(obj_mainchara)) {
	target = 1198;
	depth = 50000;
}

if (!instance_exists(target))
	exit;

if (placed_in_room) {
	if (instance_exists(target)) {
		if (point_distance(x, y, target.x, target.y) < 80) {
			placed_in_room = false;
			collect_cooldown = 0;
			homingtimer = 20;
			homing_on_player = true;
		}

		timer++;

		if ((timer % 4) == 0 && !is_culled) {
			afterimage_particle_system.x = x;
			afterimage_particle_system.y = y;
			afterimage_struct.image_index = image_index;
			afterimage_struct.image_alpha = 0.3;
			afterimage_particle_system.emit(afterimage_struct);
		}
	}

	exit;
}

if (homing_on_player) {
	physics = false;
	homingtimer += 1;
	friction = clamp((homingtimer + 12) / 4, 0.25, 1);
	gravity = lerp(0.2, 0, min(1, homingtimer / 160));
	var t = (homingtimer - 15) / 12;

	if (t >= 1)
		collect(target);

	t = clamp(t, 0, 0.5);

	if (instance_exists(target)) {
		var xp = x;
		var yp = y;
		x = lerp(x, mean(target.bbox_left, target.bbox_right), t);
		y = lerp(y, mean(target.bbox_top, target.bbox_bottom), t);
		var pd = point_distance(xp, yp, x, y);
		var pdir = point_direction(xp, yp, x, y);

		for (var i = 0; i < pd; i += 20) {
			afterimage_particle_system.x = xp + lengthdir_x(i, pdir);
			afterimage_particle_system.y = yp + lengthdir_y(i, pdir);
			afterimage_struct.image_index = image_index;
			afterimage_struct.image_alpha = 0.2;
			afterimage_particle_system.emit(afterimage_struct);
		}
	}

	var col = 65535;

	if (is_pink)
		col = 16711935;
}

image_speed = 0.5;

if (landspd > 0.25 && landlimit > 0) {
	vspeed = -abs(landspd / 1.5);

	if (!is_culled) {
		snd_stop(snd_metalhit);
		snd_play_pitch(snd_metalhit, 2);
	}

	landlimit--;
}

if (grounded)
	hspeed *= 0.8;

collect_cooldown -= 1;
