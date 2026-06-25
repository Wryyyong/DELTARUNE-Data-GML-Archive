layer_set_visible("DEBUG_ASSETS", 0);
layer_set_visible("NPCs", 0);
con = 0;
timer = 0;
init = 0;
dodgemessagecon = 0;
cut_grass_particle_system = instance_create(0, 0, obj_custom_particle_system);
cut_grass_particle_system.default_particle_data.sprite_index = spr_cutgrass_green_single;
cut_grass_particle_system.default_particle_data.image_speed = 0.2;
cut_grass_particle_system.default_particle_data.gravity = 0.5;
cut_grass_particle_system.default_particle_data.friction = 0.1;
cut_grass_particle_system.default_particle_data.lifetime = 15;
cut_grass_struct = {
	hspeed: random_range(-4, 4),
	vspeed: random_range(-1, -5),
	image_angle: random_range(-135, -45)
};
aqua_con = 0;
door_opened = 0;
npc_seth_beginning = -4;
npc_aqua_beginning = -4;
npc_seth_atstatue = -4;
npc_aqua_atstatue = -4;
npc_seth = -4;
npc_aqua_leftside = -4;
npc_aqua_rightside = -4;

if (global.flag[1455] <= 0) {
	npc_seth_beginning = scr_plat_makeactor_fromasset(findspriteinfo(spr_seth_idle, undefined));
	npc_aqua_beginning = scr_plat_makeactor_fromasset(findspriteinfo(spr_enemy_aqua_idle, undefined));
}

if (global.flag[1455] <= 1) {
	npc_seth_atstatue = scr_plat_makeactor_fromasset(findspriteinfo(spr_seth_thonk, undefined));
	npc_aqua_atstatue = scr_plat_makeactor_fromasset(findspriteinfo(spr_enemy_aqua_pose, undefined));
	npc_aqua_atstatue.visible = false;
}

if (global.flag[1455] <= 3) {
	npc_seth = scr_plat_makeactor_fromasset(findspriteinfo(spr_seth_dizzy, undefined));
	npc_aqua_rightside = scr_plat_makeactor_fromasset(findspriteinfo(spr_enemy_aqua_hype, undefined));
}

if (global.flag[1455] <= 2) {
	npc_aqua_leftside = scr_plat_makeactor_fromasset(findspriteinfo(spr_enemy_aqua_spin, undefined));

	with (npc_seth)
		visible = false;

	with (npc_aqua_rightside)
		visible = false;
}

with (npc_seth_beginning)
	visible_is_active = true;

with (npc_aqua_beginning)
	visible_is_active = true;

with (npc_seth_atstatue)
	visible_is_active = true;

with (npc_aqua_atstatue)
	visible_is_active = true;

with (npc_seth)
	visible_is_active = true;

with (npc_aqua_leftside)
	visible_is_active = true;

with (npc_aqua_rightside)
	visible_is_active = true;

sethaqua_state = 0;

set_sethaqua_state = function(arg0) {
	sethaqua_state = arg0;

	if (sethaqua_state == 0) {
		with (npc_seth_beginning)
			visible = true;

		with (npc_aqua_beginning)
			visible = true;
	} else {
		with (npc_seth_beginning)
			visible = false;

		with (npc_aqua_beginning)
			visible = false;
	}

	if (sethaqua_state == 1) {
		with (npc_seth_atstatue)
			visible = true;

		with (npc_aqua_atstatue)
			visible = true;
	} else {
		with (npc_seth_atstatue)
			visible = false;

		with (npc_aqua_atstatue)
			visible = false;
	}

	if (sethaqua_state < 2)
		aqua_con = 0;
	else
		aqua_con = 2;

	if (sethaqua_state == 2) {
		aqua_con = 0;

		with (npc_aqua_leftside)
			visible = true;
	} else {
		with (npc_aqua_leftside)
			visible = false;
	}

	if (sethaqua_state == 3) {
		aqua_con = 1;

		with (npc_seth)
			visible = true;

		with (npc_aqua_rightside)
			visible = true;

		with (obj_plat_sinerbullet) {
			scr_lerpvar("timer_inc", 1, 1.5, 30);
			scr_lerpvar("timer_inc_sine", 0, 1, 30);
		}

		with (obj_overworld_sinerbullet) {
			scr_lerpvar("timer_inc", 1, 1.5, 30);
			scr_lerpvar("timer_inc_sine", 0, 1, 30);
		}
	} else {
		with (npc_seth)
			visible = false;

		with (npc_aqua_rightside)
			visible = false;
	}

	if (global.flag[1455] == 100) {
		with (obj_plat_sinerbullet) {
			if (amp_h == 60)
				instance_destroy();
			else
				add_coin_followers(1, 10);
		}
	}

	if (sethaqua_state == 3) {
		with (obj_plat_sinerbullet) {
			if (x < 600)
				instance_destroy();
		}
	}

	if (sethaqua_state > 3 && global.flag[1455] < 100) {
		with (obj_plat_sinerbullet)
			instance_destroy();

		with (obj_overworld_sinerbullet)
			instance_destroy();

		with (obj_bulletarea_neo)
			instance_destroy();
	}
};

spawn_aqua_petals = function(arg0, arg1, arg2, arg3 = 1) {
	var _dir = 270 + irandom_range(-15, 15);
	var _len = irandom(50);

	with (instance_create(arg0 + lengthdir_x(_len, _dir), arg1 + 20 + lengthdir_y(_len * 0.5, _dir), obj_marker_fusuma_fancy)) {
		sprite_index = spr_falling_petal;
		image_index = irandom(4);
		is = 0.125 * choose(1, 0.5, 0.75);
		image_blend = c_aqua;
		scr_darksize();
		depth = arg2 + choose(-1, 1);
		direction = _dir;
		fusuma = true;
		gravity_direction = 270;
		ys = random_range(0.15, 0.25) * arg3;
		image_xscale *= choose(1, -1);
		timer = 0;

		step_func = function() {
			if (!global.pause_plat) {
				timer++;
				image_speed = is;
				vspeed -= ys;
				x = xstart + (sin(timer * 0.12) * ((timer * 0.5) + 4) * image_xscale);
				hspeed = scr_approach(hspeed, 0, 0.05);
				image_alpha -= 0.016666666666666666;

				if (image_alpha <= 0)
					instance_destroy(id);
			} else {
				vspeed = 0;
				image_speed = 0;
			}
		};
	}
};

spawn_seth_petals = function(arg0, arg1, arg2, arg3 = 1) {
	var _dir = 270 + irandom_range(-15, 15);
	var _len = irandom(50);

	with (instance_create(arg0 + lengthdir_x(_len, _dir), arg1 + 20 + lengthdir_y(_len * 0.5, _dir), obj_marker_fancy)) {
		sprite_index = spr_falling_petal;
		image_index = irandom(4);
		is = 0.125 * choose(1, 0.5, 0.75);
		image_blend = c_fuchsia;
		scr_darksize();
		depth = arg2 + choose(-1, 1);
		direction = _dir;
		gravity_direction = 270;
		ys = random_range(0.15, 0.25) * arg3;
		image_xscale *= choose(1, -1);
		timer = 0;

		step_func = function() {
			if (!global.pause_plat) {
				timer++;
				image_speed = is;
				vspeed -= ys;
				x = xstart + (sin(timer * 0.12) * ((timer * 0.5) + 4) * image_xscale);
				hspeed = scr_approach(hspeed, 0, 0.05);
				image_alpha -= 0.016666666666666666;

				if (image_alpha <= 0)
					instance_destroy(id);
			} else {
				vspeed = 0;
				image_speed = 0;
			}
		};
	}
};

left_seth_bubble = -4;
left_aqua_bubble = -4;
right_aqua_bubble = -4;
statue_aqua_bubble = -4;
right_seth_bubble = -4;
right_message_timer = 0;
