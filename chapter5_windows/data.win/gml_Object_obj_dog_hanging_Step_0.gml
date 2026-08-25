event_inherited();

with (obj_plat_player) {
	if (targetmode)
		exit;
}

t++;

if (is_platform_mode) {
	platform_mode_timer++;

	if (is_platform_mode == 1) {
		if (platform_mode_timer == 8) {
			image_alpha = 0;
			is_platform_mode = 2;
			platform_mode_timer = 0;
			x = platform_mode_target.x + platform_mode_target.hang_xoffset;
			y = platform_mode_target.y + platform_mode_target.hang_yoffset + 10;
			vspeed = 0;
		}
	} else if (is_platform_mode == 2) {
		x = platform_mode_target.x + platform_mode_target.hang_xoffset;
		vspeed += 0.2;
		gravity = 1;
		image_alpha += 0.1;

		if (y >= (platform_mode_target.y + platform_mode_target.hang_yoffset + 60)) {
			y = platform_mode_target.y + platform_mode_target.hang_yoffset + 60;
			image_alpha = 1;
			is_platform_mode = 3;
			forced_anim = true;
			vspeed = 0;
			entity_gravity = 0;
			gravity = 0;
			snd_play(snd_grab);
			back_marker = scr_dark_marker(x, y + 10, spr_plat_ralsei_hanging_back);
			back_marker.depth = depth + 1250;
		}
	}

	if (is_platform_mode == 3) {
		x = platform_mode_target.x + platform_mode_target.hang_xoffset;
		y = platform_mode_target.y + platform_mode_target.hang_yoffset + 60;
		image_xscale = 2;
		image_speed = 0;
		image_index = 0;
		vspeed = 0;
		platform.mask_index = platform.sprite_index;
	}

	if (!global.pause_plat && global.interact == 0 && is_platform_mode == 3 && instance_exists(obj_plat_player)) {
		if (obj_plat_player.ground == platform) {
			is_platform_mode = 3.1;
			global.start_in_platmode = -1;
			snd_volume(global.currentsong[1], 0, 1);

			with (obj_plat_camera)
				cutscene = true;

			global.interact = 1;

			with (obj_plat_game)
				paused = true;

			snd_play(snd_pombark);
			t = 0;
		}
	}

	if (is_platform_mode == 3.1) {
		with (obj_plat_game)
			paused = true;
	}

	if (is_platform_mode == 3.1 && t == 90) {
		is_platform_mode = 4;
		vspeed = -1;
		x = obj_plat_player.x;
		y = obj_plat_player.bbox_bottom;
		sprite_index = spr_dog_climb_front;
		image_speed = 0.125;
		t = 0;
		max_fallspeed = 99;

		with (obj_plat_player) {
			dogjoke = true;
			global.pause_plat = true;
			state = 1;
			hspeed = 0;
		}

		with (back_marker)
			instance_destroy();
	}

	if (is_platform_mode == 4) {
		if (y < (obj_plat_player.bbox_top - 20)) {
			vspeed = 0;
			sprite_index = spr_dog_walk;
			image_speed = 0;
			is_platform_mode = 5;
			t = 0;
		}
	}

	if (is_platform_mode == 5) {
		if (t == 20)
			image_speed = 1;

		if (t == 40) {
			hspeed = -13;
			snd_play(snd_pombark);
			gravity = 1;
			vspeed = -20;
			paused_dir = direction;
			paused_spd = speed;
			paused_spr = sprite_index;
			paused_img = image_index;
			paused_imgspd = image_speed;
			entity_gravity = gravity;

			with (obj_plat_game)
				paused = false;

			snd_play(snd_whack_absurdlyloud, 0.2, 1);
			snd_play(snd_glove_launch);
			scr_plat_vfx(3352);
			scr_plat_vfx(352).image_angle = 270;

			with (obj_plat_player) {
				vspeed = 20;
				ground = -4;
				grounded = false;
				physics = false;
				entity_gravity = 20;
				y += 2;
				state = 0;
				max_fallspeed = 40;
				dogjoke = 2;
				global.interact = 1;
			}

			snd_play(snd_fall);
		}

		if (obj_plat_player.y > (cameray() + 700)) {
			is_platform_mode = 6;

			with (instance_create(obj_plat_player.x, cameray() + cameraheight() + 60, obj_animation)) {
				sprite_index = spr_realisticexplosion;
				image_xscale = 6;
				image_yscale = 8;
				snd_play(snd_badexplosion);
			}

			t = 0;
		}
	} else if (is_platform_mode == 6) {
		if (t >= 20) {
			with (obj_plat_player) {
				fallen_in_pit = 1;
				dogjoke = false;
				state = 0;
			}

			with (obj_dw_dogplatforming)
				set_trolled();

			instance_destroy();
		}
	}
}

if (is_platform_mode < 3) {
	if (i_ex(back_marker)) {
		with (back_marker)
			instance_destroy();
	}
}

if (is_platform_mode == 5 && t >= 10) {
	platform.mask_index = spr_plat_blankmask;
} else if (is_platform_mode >= 3) {
	if (instance_exists(platform)) {
		platform.mask_index = platform.sprite_index;

		if (is_platform_mode == 3) {
			platform.x = x - (0.75 * platform.sprite_width);
			platform.y = y - 12;
		}
	}
} else {
	platform.mask_index = spr_plat_blankmask;
	platform.image_xscale = 1.5;
	platform.image_yscale = 2;
	platform.x = x - (0.75 * platform.sprite_width);
	platform.y = y - 12;
}

if (is_platform_mode > 1)
	physics = false;
else
	physics = true;
