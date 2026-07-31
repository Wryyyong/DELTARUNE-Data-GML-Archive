if (!init) {
	init = 1;

	if (global.plot >= 350) {
		with (obj_knifewall_generator)
			instance_destroy();
	}

	scr_miniface_init_flowers();
}

if (!global.pause_plat)
	timer++;

if (!global.pause_plat && con == 0 && scr_trigcheck_ext("startscene", 912)) {
	con = 0.5;
	timer = 0;

	if (obj_plat_player.x < (camerax() + (0.5 * camerawidth()))) {
		with (obj_plat_player) {
			dashing = false;
			dashing_end = 15;
			snd_play(snd_wing);
		}

		scr_delay_var("con", 1, 14);
	} else if (obj_plat_player.x > (camerax() + (0.8 * camerawidth()))) {
		global.interact = 1;

		with (obj_plat_player) {
			state = 1;
			key_left_override = true;
		}

		scr_delay_var("con", 1, 30);
	} else {
		con = 1;
	}
}

if (con == 1) {
	with (obj_plat_player) {
		state = 0;
		key_left_override = false;
	}

	block = instance_create(600, cameray(), obj_plat_block);
	block.image_yscale = 20;
	block.visible = 0;
	block = instance_create(0, cameray(), obj_plat_block);
	block.image_yscale = 20;
	block.visible = 0;
	con = 1.5;
	scr_delay_var("con", 2, 2);

	with (obj_dialoguer_plat)
		instance_destroy();

	global.interact = 1;
	cutscene_master = scr_cutscene_make();
	c_pannable(1);
	c_mus2("volume", 0, 15);
	scr_maincharacters_actors();
	scr_get_plat_followers();
	c_wait(15);
	c_mus("free");
	c_var_instance(497, "aquasprite", 6800);
	c_var_instance(497, "aqua_image_speed", 0.25);
	c_speaker("aqua");
	c_msgsetsubloc(0, "~1* Uuu^1, look^1! They're following^1,~2they're following!/", (global.lang == "ja") ? "\\m0\t\t\t" : "\\m0\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_verticalwind_slash_Step_0_gml_75_0");
	c_facenext("seth", 0);
	c_msgnextsubloc("~1* We've got it this time^1, Aqua!/", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_verticalwind_slash_Step_0_gml_77_0");
	c_msgvar_instance(497, "sethsprite", 6632);
	c_msgnextsubloc("~1* Just..^1. use the wind to your~2advantage!/", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_verticalwind_slash_Step_0_gml_79_0");
	c_facenext("aqua", 0);
	c_msgnextsubloc("~1* Uuu^1, okay!/%", (global.lang == "ja") ? "\\m0\t\t\t" : "\\m0\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_cliff_verticalwind_slash_Step_0_gml_81_0");
	c_msgvar_instance(497, "aquasprite", 2817);
	c_talk_wait();
	c_var_instance(497, "sethsprite", 2003);
	c_var_instance(497, "seth_image_speed", 0.25);
	c_customfunc(function(arg0) {
		scr_plat_barrier_enable();

		with (obj_knifewall_generator)
			create_knife_arc(8);
	}, []);
	c_wait(5);
	c_actortokris();
	c_actortocaterpillar();
}

if (con == 2 && !i_ex(obj_cutscene_master)) {
	global.interact = 0;
	con = 3;
	snd_free_all();
	scr_musicer("battle.ogg", undefined, undefined, undefined, 5);

	with (obj_knifewall_generator)
		con = 7;
}

if (con == 3 || con == 0) {
	if (obj_knifewall_generator.con == 3) {
		timer = 0;
		con = 4;
		obj_plat_camera.cutscene = 1;
		global.plot = 350;
	}
}

if (con == 4 && !global.pause_plat) {
	if (timer < 100) {
		with (obj_plat_camera)
			y -= (0.03 * other.timer);

		with (obj_plat_player) {
			y -= 1;
			vspeed = -1.35;
			gravity = 0;
			jumping = 2;
			entity_gravity = 0;
			grounded = false;
		}
	}

	if (timer == 100) {
		obj_plat_camera.cutscene = 0;

		with (obj_plat_camera)
			reset_all_lerps();

		con = 5;
	}
}

if (con == 9) {
	if (scr_wind_direction() == 90 && !global.pause_plat && global.interact == 0) {
		con = 10;
		global.interact = 1;
		obj_plat_player.hspeed = 0;
		timer = 0;
	}
}

if (global.pause_plat)
	exit;

if (con == 10) {
	if (timer == 1) {
		with (obj_plat_player) {
			if (grounded)
				shake = 4;
		}

		with (obj_plat_follower) {
			if (grounded)
				shake = 4;

			caterpillarmode = false;
			state = -1;
			important = true;
		}
	}

	if (timer >= 11) {
		with (obj_doorAnyVert)
			ystart = cameray() - 120;

		with (obj_plat_player) {
			y -= ((other.timer - 11) * 0.5);

			if (vspeed > 0)
				vspeed *= 0.5;

			gravity = 0;
			entity_gravity = 0;
			jumping = true;
			wallcollision = 0;
			physics = 0;
			grounded = false;
		}

		with (obj_plat_follower) {
			if (grounded) {
				vspeed = -2;
				grounded = false;
			}

			y -= ((other.timer - 11) * 0.2);

			if (vspeed > 0)
				vspeed *= 0.5;

			gravity = 0;
			entity_gravity = 0;
			jumping = true;
			wallcollision = 0;
			physics = 0;
			grounded = false;
		}
	}
}
