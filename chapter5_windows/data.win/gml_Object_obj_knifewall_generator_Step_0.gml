if (!init)
	init = true;

if (!global.pause_plat)
	timer += 1;

if ((timer % 6) == 0 && con != 3 && con != 4)
	spawn_aqua_petals(x + aquax, (y + aquay) - 20, depth, 0.2, 0.6);

if (con == 0) {
	if (scr_trigcheck_ext("enable", 910)) {
		con = 1;
		timer = 0;
	}
}

if (con == 1) {
	if (timer == 1) {
		if (textcon == 0) {
			textcon = 1;
			aquasprite = 3450;
			sethsprite = 7305;
		}
	}

	if (!d_plat_exists(4) && timer >= 10) {
		con = 2;
		timer = 0;
		aquasprite = 3542;
		sethsprite = 2001;
	}
}

if (con == 2) {
	if (timer == 1) {
		for (var i = -10; i < 10; i++) {
			create_fake_bullet(i);
			aquasprite = 3477;
		}
	}

	if (timer >= 60) {
		var ii = floor(cameray() / 60) - 2.2;

		for (var i = ii; i <= (ii + 11); i++) {
			create_bullet(i * 60);
			aquasprite = 3542;
		}

		timer = 0;
	}
}

if ((con == 7 || con < 3) && scr_wind_direction() == 90 && !global.pause_plat) {
	con = 3;
	scr_plat_barrier_toggle_vertical(true);
	timer = 0;

	with (obj_plat_windcontroller_new)
		boost_wind(999999999);

	with (obj_plat_aquaknife_3d) {
		con = 3;
		gravity = 1;
		image_index = 0;
		gravity_direction = 90;
		damage = 0;
		scr_doom(self, 200);
	}

	aquasprite = 4552;
	sethsprite = 6737;
	aqua_image_speed = 0.25;
	seth_image_speed = 0.2;
}

if (!global.pause_plat) {
	aqua_idx += aqua_image_speed;
	seth_idx += seth_image_speed;
}

if (con == 3 && !global.pause_plat) {
	if (timer == 30) {
		with (obj_darkcontroller)
			charcon = 0;

		sethsprite = 7256;
		sethx += 18;
		sethy += 20;

		with (obj_plat_text_at_bottom_zone)
			image_yscale *= 3;

		scr_speaker("seth");
		msgsetsubloc(0, "~1* Hey!^1! That's not supposed to go~2UP!!!/", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_knifewall_generator_slash_Step_0_gml_88_0");
		scr_anyface_next("aqua", 0);
		msgnextsubloc("~1* Uee hee hee!^1! I can feel the sky!!/%", (global.lang == "ja") ? "\\m0\t\t\t" : "\\m0\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_knifewall_generator_slash_Step_0_gml_90_0");
		d_make_plat(0, 5, undefined, undefined, 1);
	}

	if (timer >= 30)
		sethangle -= 1;

	if (timer == 90) {
		with (obj_plat_windcontroller_new) {
			severe = true;
			var pitchsnd = snd_play(snd_wing, 0.8, 0.5);
			snd_pitch_time(pitchsnd, 1.6, 25);
			boost_wind(999999999);
			rising_section = true;

			with (obj_plat_wind)
				strength += 0.5;
		}

		with (obj_plat_wind)
			controllable = true;
	}

	if (timer < 90 && (timer % 3) == 0) {
		var knife = instance_create(x + aquax, y + aquay, obj_plat_aquaknife_3d);

		with (knife) {
			damage = 0;
			depth = other.depth + 5;
			image_angle = random_range(0, 360);
			direction = random_range(70, 110);
			speed = 4;
			image_alpha = 1;
			con = 3;
			gravity = 1;
			image_index = 0;
			gravity_direction = 90;
			scr_doom(self, 30);
		}
	}

	if (timer == 210) {
		con = 4;
		timer = 0;
	}
}

if (con == 4 && !global.pause_plat) {
	var dd = 0;
	sethangle -= (1 + (0.01 * timer));

	if (i_ex(obj_plat_player)) {
		if (last_player_y == -1)
			last_player_y = obj_plat_player.y;

		dd = obj_plat_player.y - last_player_y;
		last_player_y = obj_plat_player.y;
	}

	with (obj_plat_wind)
		strength = min(5, strength + (0.000006 * other.timer));

	sound_pitch(global.currentsong[1], lerp(1, 1.5, (room_height - obj_plat_player.y) / room_height));
	var last_flydistance = flydistance;
	flydistance += (abs(dd) - 2);
	var interval = ceil(lerp(32, 3, ease_out_sine(clamp01(timer / 460), 0, 1, 1)));

	if ((timer % interval) == 0 && cameray() > 160)
		create_swirling_knife(random_range(-0.45, 0.45) * camerawidth(), 0, 0);

	if (timer == 200) {
		var wallet = instance_create(camerax() + (0.3 * camerawidth()), cameray() - 40, obj_plat_enm_wallet);
		scr_speaker("seth");
		msgsetsubloc(0, "~1* My wallet!!!!", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_knifewall_generator_slash_Step_0_gml_157_0");
		d_make_plat(0, 5, undefined, undefined, 1);
		sethsprite = 675;
	}

	if (timer == 440) {
		var wallet = instance_create(camerax() + (0.7 * camerawidth()), cameray() - 40, obj_plat_enm_wallet);
		scr_speaker("seth");
		msgsetsubloc(0, "~1* My other wallet!!!!", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_knifewall_generator_slash_Step_0_gml_165_0");
		d_make_plat(0, 5, undefined, undefined, 1);
	}
}

if (con == 7) {
	knife_phase_timer++;

	if (knife_phase_timer == 210) {
		with (obj_plat_text_at_bottom_zone)
			image_yscale *= 3;

		scr_speaker("aqua");
		msgsetsubloc(0, "~1* Uuu^1, am I using the wind?", (global.lang == "ja") ? "\\m0\t\t\t" : "\\m0\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_knifewall_generator_slash_Step_0_gml_175_0");
		scr_anyface_next("seth", 0);
		msgnextsubloc("~1* Umm^1, I think so!", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_knifewall_generator_slash_Step_0_gml_177_0");
		d_make_plat(0, 2, undefined, undefined, 1);
	}

	if (array_length(arc_knives) > 0) {
		if (timer == 27) {
			aquasprite = 3992;
			aqua_image_speed = 0;
			scr_lerpvar("aqua_idx", 1, 4, 5);
		}

		if (timer > 35) {
			timer = 25;
			shoot_knife(-1, obj_plat_player.x, obj_plat_player.y);
		}
	} else if (timer == 70) {
		create_knife_arc(irandom_range(5, 9));
	}
}
