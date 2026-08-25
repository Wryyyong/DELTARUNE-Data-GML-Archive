if (!init) {
	init = true;
	depthbonus = 0;

	if (scr_flag_get_ext(1867, 0) == 1)
		dog = false;

	if (scr_flag_get_ext(1867, 1) == 1)
		dog = false;

	hook = instance_create_depth(x, y + 80, depth, obj_ralsei_hook);

	with (hook) {
		dog = other.dog;
		sprite_index = other.sprite_index;
		image_index = 2;
		image_speed = 0;
		menu_name = stringsetloc("Hook", "obj_plat_vinehook_small_slash_Step_0_gml_16_0");
		menu_name_orig = menu_name;
		menu_desc_orig = menu_desc;

		if (dog) {
			menu_name = stringsetloc("Dog", "obj_plat_vinehook_small_slash_Step_0_gml_18_0");
			menu_desc = stringsetloc("If it hooks, a dog will hang.", "obj_plat_vinehook_small_slash_Step_0_gml_19_0");
		}

		owner = other;
		can_cut_down = other.can_cut_down;
		causes_splat = other.splats;
		hang_yoffset = 30;
		hang_xoffset = 14;

		if (!other.retreats) {
			hang_yoffset -= 10;
		} else {
			hang_yoffset += 50;
			hang_xoffset += 6;
		}

		image_xscale = other.image_xscale;
		image_yscale = other.image_yscale;
	}
}

if (global.pause_plat)
	exit;

if (retreats) {
	if (retreat_state == 0) {
		if (hook.ralsei_ready) {
			retreat_timer++;
			var maximum = 120;

			if (retreat_timer == (maximum - 30)) {
				scr_shakeobj(hook);
				snd_play(snd_grab);
			}

			if (retreat_timer == maximum) {
				retreat_state = 1;

				with (obj_plat_follower)
					ralsei_fall_down(60);

				retreat_timer = 0;
			}
		} else if (retreat_timer > 0) {
			with (hook) {
				_act.blocked = true;

				if (_actsu != -4)
					_actsu.blocked = true;
			}

			retreat_state = 1;
			retreat_timer = 0;
		}
	} else {
		with (hook) {
			_act.blocked = true;

			if (_actsu != -4)
				_actsu.blocked = true;
		}

		retreat_timer++;

		if (retreat_timer == 1) {
			with (hook)
				image_index = 1;
		}

		if (retreat_timer == -1) {
			retreat_state = 0;
			retreat_timer = 0;

			with (hook) {
				_act.blocked = false;

				if (_actsu != -4)
					_actsu.blocked = false;
			}

			with (hook)
				image_index = 0;
		}
	}
}
