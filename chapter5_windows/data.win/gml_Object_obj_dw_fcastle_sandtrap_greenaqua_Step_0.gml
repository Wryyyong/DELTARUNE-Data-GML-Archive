fulltimer++;

if (vinit == 0) {
	if (version == 2) {
		var loc = findspriteinfo(spr_aqua_green_hold, "cut_blue", undefined, undefined);
		x = loc.x - 14;
		y = loc.y - 118;
		xstart = x;
		ystart = y;
	}

	makeExitSplash();
	vinit = 1;
}

if (floating)
	siner++;

if (con == 0) {
	timer++;

	if (timer == 1) {
		aqua.vsp = 0.5;
		aqua.vsp = -16;
		aqua.image_index = 2.5;
		aqua.image_speed = 0.5;
		aqua.sprite_index = spr_aqua_green_spin;

		if (version == 2)
			aqua.sprite_index = spr_enemy_aqua_spin;

		delay_function(function() {
			with (obj_dw_fcastle_sandtrap_greenaqua)
				entranceSplash();
		}, 23);
	}

	if (timer > 1) {
		if (aqua.y < aqua.ylimit && !limit) {
			limit = true;
		} else if (aqua.y == aqua.ylimit) {
			floating = true;
			aqua.sprite_index = spr_aqua_green_hold;

			if (version == 0) {
				scissors = true;
			} else {
				aqua.sprite_index = spr_enemy_aqua_idle_r;
				aqua.image_speed = 0.25;
			}

			timer = 0;
			con = 0.5;
		}
	}
}

if (con == 0.5) {
	timer++;

	if (timer == 10) {
		if (version == 0) {
			scr_miniface_init_flowers();
			scr_speaker("aqua");
			msgsetsubloc(0, "~1* Here^1, evidence^1! I did it^1,~2I did it!/", (global.lang == "ja") ? "\\m0\t\t\t" : "\\m0\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_sandtrap_greenaqua_slash_Step_0_gml_73_0");
			scr_anyface_next("no_name", 0);
			msgnextloc("* (SCISSORS was added to your EVIDENCE.)/%", "obj_dw_fcastle_sandtrap_greenaqua_slash_Step_0_gml_75_0");
			scr_msgno_func(2, function() {
				snd_play(snd_item);

				with (obj_dw_fcastle_sandtrap_greenaqua)
					scissors = false;
			});
			d_make();
			timer = 0;
			con = 1;
		} else {
			con = -20;
			scr_debug_print(fulltimer);
		}
	}
}

if (con == 1 && !d_ex()) {
	floating = false;
	makeExitSplash();

	with (aqua) {
		vsp = -12;
		image_index = 98;
		image_speed = -0.5;
		sprite_index = spr_aqua_green_spin;
	}

	if (version == 2)
		aqua.sprite_index = spr_enemy_aqua_spin;

	delay_function(function() {
		with (obj_dw_fcastle_sandtrap_greenaqua)
			entranceSplash();
	}, 19);
	limit = false;
	con = 2;
}

if (con == 2) {
	if (aqua.y > (aqua.ylimit + 80)) {
		if (version != 2) {
			global.interact = 0;
			global.facing = 0;
		}

		if (version == 0)
			scr_keyitemget(20);

		instance_destroy();
	}
}

with (aqua) {
	x += hsp;
	vsp += grav;
	y += vsp;
	image_index += image_speed;
}
