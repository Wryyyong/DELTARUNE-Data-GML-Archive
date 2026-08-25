if (global.entrance == 0) {
	global.start_in_platmode = 1;

	for (i = 0; i < 5; i += 1) {
		if (global.hp[i] < global.maxhp[i])
			global.hp[i] = global.maxhp[i];
	}
}

layer_set_visible("DEBUG_ASSETS", 0);
layer_set_visible("NPCs", 0);
con = 0;
timer = 0;
init = 0;
cutscenecon = 0;
waves = ["aqua", "yellow", "glove1", "glove2"];
current_wave_index = 0;
fake_floor_y = 732;
bg_blend = 4278211737;
gauntlet_defeated = global.plot >= 475;

if (gauntlet_defeated) {
	con = -1;
	cutscenecon = -1;
}

npc_orange = scr_plat_makeactor_fromasset(findspriteinfo(spr_orange_mad, "NPCs"));
npc_yellow = scr_plat_makeactor_fromasset(findspriteinfo(spr_yellow_point_left, "NPCs"));
npc_green = scr_plat_makeactor_fromasset(findspriteinfo(spr_green_shrug, "NPCs"));
npc_aqua = scr_plat_makeactor_fromasset(findspriteinfo(spr_enemy_aqua_spin, "NPCs"));
npc_blue = scr_plat_makeactor_fromasset(findspriteinfo(spr_blue_walk_r, "NPCs"));
npc_seth = scr_plat_makeactor_fromasset(findspriteinfo(spr_seth_point_r, "NPCs"));
camera_marker_name = "glovecombat";

on_wave_end = function() {
	current_wave_index++;
	cutscenecon = 3;
};

start_next_wave = function() {
	with (obj_enemy_wave) {
		if (extflag == other.waves[other.current_wave_index]) {
			start_wave();
			on_wave_end = other.on_wave_end;
		}
	}
};

spawn_aqua_petals = function(arg0, arg1, arg2, arg3 = 1, arg4 = 0) {
	var _dir = 270 + irandom_range(-15, 15);
	var _len = irandom(50);

	with (instance_create(arg0 + lengthdir_x(_len, _dir), arg1 + 20 + lengthdir_y(_len * 0.5, _dir), obj_marker_fancy)) {
		sprite_index = spr_falling_petal;
		image_index = irandom(4);
		is = 0.125 * choose(1, 0.5, 0.75);
		image_blend = merge_color(c_aqua, c_black, 0.5 + (0.5 * arg4));
		scr_darksize();
		image_xscale *= lerp(1, 0.5, arg4);
		image_yscale *= lerp(1, 0.5, arg4);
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

blast_seth_aqua_offscreen = function() {
	with (npc_seth) {
		con = 10;
		hspeed = 11;
		vspeed = -12;
		scr_doom(self, 60);
		entity_gravity = 1;
		wallcollision = 0;
		physics = 0;
		force_animation(3881);
	}

	with (npc_aqua) {
		animstate = 2;
		con = 10;
		hspeed = 8;
		vspeed = -10;
		scr_doom(self, 60);
		entity_gravity = 1;
		wallcollision = 0;
		physics = 0;
		force_animation(4552);
	}
};

blast_blue_yellow_offscreen = function() {
	with (npc_yellow) {
		con = 10;
		hspeed = 9;
		vspeed = -10;
		scr_doom(self, 60);
		entity_gravity = 1;
		wallcollision = 0;
		physics = 0;
		force_animation(968);
	}

	with (npc_blue) {
		animstate = 2;
		con = 10;
		hspeed = 10;
		vspeed = -12;
		scr_doom(self, 60);
		entity_gravity = 1;
		gravity = 1;
		wallcollision = 0;
		physics = 0;
		force_animation(6415);
	}
};

wardrobe = -4;

spawn_wardrobe = function() {
	var struc = {
		image_xscale: 2,
		image_yscale: 2,
		ropecolor: 16776960,
		nodecount: 15,
		nodelength: 15,
		attached_object_index: 293,
		weight: 3,
		attached_object_struct: {
			image_xscale: 2,
			image_yscale: 2,
			sprite_index: spr_dw_ralseicupboard_topcenteralign
		}
	};
	var gm_wardrobe = scr_genmarker("wardrobe");

	with (instance_create_depth(gm_wardrobe.x, gm_wardrobe.y + 160, 50000, obj_plat_stringed_object, struc)) {
		other.wardrobe = id;
		ropefade = false;
		rope_active = true;
		scr_lerpvar("vspeed", 10, 0, 20);
		add_force(lengthdir_x(3, 0), lengthdir_y(3, 0) - 1.6666666666666667);
	}
};

npc_hat = instance_create(-100, -100, obj_marker_fancy);

with (npc_hat) {
	con = 0;
	yel = other.npc_yellow;
	timer = 0;
	sprite_index = spr_yellow_hat_spin;
	scr_darksize();
	image_speed = 0.25;
	image_blend = c_gray;
	image_xscale = -2;
	y = yel.y - 300;
	hspeed = 0;
	vspeed = 0;
	_vspeed = 0;

	step_func = function() {
		if (global.pause_plat)
			exit;

		if (con == 1) {
			timer++;
			_vspeed = min(_vspeed + 0.2, 8);
			y += _vspeed;
			var goalx = yel.x - 14;
			var goaly = yel.y;
			var amp = abs(y - yel.y) * 0.2;
			image_speed = 0.25 + (sin(0.15 * timer) * 0.3) + (sin(0.05 * timer) * 0.1);
			x = (goalx + (amp * sin(timer * 0.08))) - (sin((timer + 0.32) * 0.03) * amp * 1.3);

			if (y >= (goaly - 40)) {
				snd_play(snd_item);

				with (yel) {
					force_animation(106);
					x -= 3;
				}

				instance_destroy();
			}
		}
	};
}
