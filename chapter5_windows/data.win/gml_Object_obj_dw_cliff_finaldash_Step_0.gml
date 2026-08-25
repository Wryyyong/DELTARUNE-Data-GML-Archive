if (!init) {
	init = 1;
	var xx = 0;

	with (obj_mainchara)
		xx = x;

	with (obj_plat_player)
		xx = x;

	if (xx > 1000) {
		with (obj_plat_cam_clampzone) {
			if (gradual_extflag == "gradual_2") {
				ymin = 640;
				ymax = 640;
			}
		}
	}
}

with (obj_papergrass)
	visible = 0;

if (cutscenecon == 0) {
	npc_aqua = scr_plat_makeactor_fromasset(findspriteinfo(spr_aqua_sit_smile, undefined));
	npc_seth = scr_plat_makeactor_fromasset(findspriteinfo(spr_seth_idle, undefined));

	with (npc_aqua) {
		con = -1;
		custom_behaviour(function() {
			wallcollision = 0;
			physics = 0;
			vspeed = 0;
			hspeed = 0;
			gravity = 0;
			entity_gravity = 0;

			if (instance_exists(obj_plat_player)) {
				if (con == -1) {
					con = 0;
					scr_plat_depthcast();
				}

				if (con == 0 && obj_plat_player.x > (x - 200) && obj_plat_player.x < (x - 60)) {
					con = 1;
					force_animation(2396);
					x -= 2;
					y -= 4;
				} else if (con == 1 && (obj_plat_player.x < (x - 300) || obj_plat_player.x > x)) {
					con = 0;
					force_animation(7722);
					x += 2;
					y += 4;
				}
			}
		});
	}

	with (npc_seth) {
		con = -1;
		timer = 0;
		force_yplat = true;
		custom_behaviour(function() {
			if (con == -1) {
				depth = 1899;
				con = 0;
				wallcollision = 0;
				physics = 0;
				vspeed = 0;
				hspeed = 0;
				gravity = 0;
				image_xscale *= -1;
				x -= 52;
				entity_gravity = 0;
			}

			if (!global.pause_plat) {
				timer++;

				if (con < 6 && instance_exists(obj_plat_player) && obj_plat_player.dashing) {
					con = 6;
					global.plot = max(global.plot, 340);
					force_animation(3881);
					image_speed = 0.5;
					hspeed = 8;
					vspeed = -4;
					gravity = 0.5;
				}

				if (con == 0) {
					if (timer == 1) {
						force_animation(2827);
						vspeed = -0.5;
						image_speed = 0.25;
					}

					if (timer == 60) {
						con = 1;
						timer = 0;
						vspeed = 0;
						image_speed = 0;
					}
				} else if (con == 1) {
					if (timer == 20)
						scr_shakeobj();

					if (timer == 35) {
						force_animation(3927);
						image_speed = 0.5;
						x -= 6;
						y -= 10;
						vspeed = 1;
					}

					if (timer == 65) {
						con = 2;
						timer = 0;
						vspeed = 0;
					}
				} else if (con == 2) {
					if (timer == 1) {
						force_animation(6192);
						image_speed = 0.25;
						y += 10;
						sprite_image_index = 0;
					}

					if (timer == 16)
						image_speed = 0;

					if (timer == 36) {
						con = 0;
						timer = -12;
						x += 6;
						y -= 0;
						force_animation(2827);
					}
				}
			}
		});
	}

	cutscenecon = 1;
}

with (obj_plat_player)
	respawn_leap_enabled = false;
