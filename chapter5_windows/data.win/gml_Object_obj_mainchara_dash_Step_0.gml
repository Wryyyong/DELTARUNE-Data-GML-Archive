if (drown) {
	visible = 0;
	speed = 0;
	exit;
}

if (hitstop)
	exit;

if (disable_control)
	scr_get_inputs(false);
else
	scr_get_inputs(true);

t++;
shake = max(0, shake - 1);
shake_angle = scr_wrap(shake_angle + 80 + irandom(40), 0, 360);
scr_depth_alt();

if (wraparound) {
	if (x > (room_width + (sprite_width / 2))) {
		x -= (room_width + (sprite_width / 2));
		x = 0;
	}

	if (x < (-sprite_width / 2))
		x += (room_width + (sprite_width / 2));
}

if (!impacted) {
	if ((t % 2) == 0 && (make_afterimages || jumping)) {
		afterimage = scr_afterimage_monochrome(14522675, true);

		with (afterimage) {
			y = other.y - other.jumppos;
			image_alpha = 0.5;
			fadeSpeed = 0.04;
			scr_depth_alt();
			depth += 1000;
		}
	}

	var _haccel = 1;
	var _vaccel = 3;
	var hspeedinfluence = 0;
	hsp_goal = (runspeed * sign(image_xscale)) + (hinput * hspeedinfluence);

	if (touching_mud) {
		mudstay += 1;
		hsp_goal = lerp(hsp_goal, hsp_goal * 0.25, min(mudstay / 2, 1));

		if ((dashtimer % 6) == 0) {
			snd_play(snd_splash, 0.15, random_range(0.4, 0.7));

			with (scr_vfx_above(7963)) {
				die_animend = 1;
				image_blend = #774400;
			}
		}
	} else {
		mudstay = max(mudstay - 1, 0);
		hsp_goal = lerp(hsp_goal * 0.75, hsp_goal, min((20 - mudstay) / 2, 1));
	}

	touching_mud = false;

	if (mudstay >= 22) {
		if (!stopping) {
			cam.accel = 0.1;
			snd_play(snd_wing);
			stopping = 1;
			scr_lerpvar("runspeed", runspeed, 0, 7);
			scr_lerpvar("speed", speed, 0, 10);
			alarm[2] = 10;
		}
	}

	vsp_goal = vinput * 8;

	if (runspeed != 0)
		image_speed = abs(hsp_goal / runspeed) / 3;

	if (stopping) {
		_haccel = 1.5;

		if (instance_exists(obj_dw_cliff_gardentransition_new))
			_haccel = 0.01;

		_vaccel = 3;
		hsp_goal = 0;
		vsp_goal = 0;
		sprite_index = spr_kris_plat_turn;
		image_index = 0;

		if (!jumping && abs(hspeed) > 0 && (t % 2) == 0) {
			with (scr_vfx_above(5967)) {
				depth = other.depth + 2;
				y = other.bbox_bottom;
				image_xscale = other.image_xscale;
			}
		}
	} else if (!jumping) {
		sprite_index = spr_kris_plat_run;
	} else if (jumpspd >= 0) {
		sprite_index = spr_kris_jump_up;
	} else {
		sprite_index = spr_kris_jump_down;
	}

	hspeed = scr_clamp_gradual(hspeed, hsp_goal, hsp_goal, _haccel);
	vspeed = scr_clamp_gradual(vspeed, vsp_goal, vsp_goal, _vaccel);
}

var _can_drown = 1;

if (jumping) {
	_can_drown = 0;
	jumppos += jumpspd;
	jumpspd -= jumpgravity;

	with (cam) {
	}

	if (jumppos <= 0) {
		jumppos = 0;
		jumping = 0;

		if (impacted) {
			if (bounces > 0) {
				_can_drown = 1;
				bounces--;
				jumping = 1;
				jumpspd = bonkheight;
				hspeed *= 0.75;
				snd_play_pitch(snd_punchmed, 0.9);
				shake = 4;
			} else {
				snd_play_pitch(snd_noise, 1.1);
				hspeed = 0;
				sprite_index = spr_kris_plat_land;
				alarm[2] = 10;
				image_index = 0;
				image_speed = 0.25;
			}
		}
	}
}

if (!instance_place(x, y, obj_solidblock)) {
	last_openX = x;
	last_openY = y;
}

dashtimer++;
spawn_water_splash = false;

if (_can_drown && collision_line(x, bbox_bottom - 6, x, bbox_bottom, obj_waterpit, 0, 0) && !drown) {
	var pit = instance_place(x, y + 6, obj_waterpit);

	if (pit.dash_across && !impacted) {
		if (pit.ripple_palette == 0) {
			spawn_water_splash = 1;

			if ((dashtimer % 4) == 0) {
				snd_play(snd_splash, 0.15, random_range(1.6, 1.8));

				with (instance_create_depth(x, y + 30, depth + 200, obj_animation)) {
					scr_darksize();
					sprite_index = spr_dash_ripple;

					if (pit.ripple_palette == 1)
						sprite_index = spr_dash_ripple_dark;

					image_speed = 1;
					image_xscale = other.image_xscale;
					hspeed = other.hspeed;
				}
			}
		} else {
			spawn_water_splash = 2;

			if ((dashtimer % 4) == 0) {
				snd_play(snd_splash, 0.15, random_range(1.6, 1.8));
				scr_make_ripple(x, y + 30, 120, 4600106, 400, 20, 16, 1999000, hspeed * 0.5, 0, 0, 0, 3);
			}
		}
	} else {
		audio_stop_sound(snd_punchmed);
		snd_play(snd_splash);
		drown = 1;

		with (scr_vfx_above(7963))
			die_animend = 1;

		visible = 0;

		with (obj_plat_dashlines)
			owner = -4;

		alarm[0] = 20;
		alarm[1] = 40;
		exit;
	}
}

if (battlemode == 1) {
	global.inv -= 1;

	if (global.inv < 0) {
		with (collision_rectangle(x - 9, y + 1, x + 14, y + 14, obj_overworldbulletparent, 1, 0)) {
			event_user(5);
			scr_shakescreen();
			show_debug_message("hit!");
		}
	}
}

if ((place_meeting(x, y - abs(vspeed) - 2, obj_solidblock) || place_meeting(x, y - abs(vspeed) - 2, obj_solidblocksized_dash)) && vspeed <= 0)
	vspeed = 0;

if ((place_meeting(x, y + abs(vspeed) + 6, obj_solidblock) || place_meeting(x, y + abs(vspeed) + 6, obj_solidblocksized_dash)) && vspeed >= 0)
	vspeed = 0;

var solidblock = instance_place(x + (runspeed_max * image_xscale), y, obj_solidblock);

if (solidblock == -4)
	solidblock = instance_place(x + (runspeed_max * image_xscale), y, obj_solidblocksized_dash);

if ((solidblock && solidblock.object_index != obj_leafpile && solidblock.object_index != obj_solidblocksized_nodash && !object_is_ancestor(solidblock.object_index, obj_solidblocksized_nodash)) && !jumping && !impacted) {
	if (solidblock) {
		if (variable_instance_exists(solidblock.id, "__has_spinner"))
			exit;

		if (solidblock.object_index == obj_sdl_dark || solidblock.object_index == obj_sdr_dark) {
			vspeed = (-runspeed * solidblock.image_yscale) / solidblock.image_xscale;
			on_slope = 5;
			exit;
		} else if (solidblock.object_index == obj_sul_dark || solidblock.object_index == obj_sur_dark) {
			vspeed = (runspeed * solidblock.image_yscale) / solidblock.image_xscale;
			on_slope = 5;
			exit;
		}
	}

	alarm[2] = -1;
	impacted = 1;

	with (collision_rectangle(bbox_left - 120, bbox_top, bbox_right + 120, bbox_bottom, obj_treasure_fox, false, true)) {
		if (con == 0) {
			con = 25;
			timer = 0;
			dir = -sign(image_xscale);
		}
	}

	bounces = 0;
	shake = 10;
	sprite_index = spr_plat_kris_ball;
	image_speed = 0.25;
	hspeed = -image_xscale * 1.5;
	vspeed = 0;
	jumping = 1;
	jumpspd = bonkheight;
	jumpgravity = 1.25;
	cam.accel = 0;
	snd_play_pitch(snd_cymbal, 1.2);
	snd_play(snd_punchmed);

	with (instance_create(x + (20 * image_xscale), y, obj_plat_vfx)) {
		sprite_index = spr_smack_vfx;
		alarm[0] = 2;
		image_angle = 90 * irandom(3);
	}

	with (obj_caterpillar_dash)
		bonk_x = other.x;
}
