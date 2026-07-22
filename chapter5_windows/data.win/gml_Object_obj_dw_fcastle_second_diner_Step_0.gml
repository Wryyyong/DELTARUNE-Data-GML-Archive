if (!init) {
	init = 1;
	var sprite_layer = layer_get_id("SIGN");
	var signsprite = findsprite(spr_dw_fcastle_second_diner_sign_en, sprite_layer);

	if (global.lang == "ja") {
		if (layer_sprite_exists(sprite_layer, signsprite))
			layer_sprite_change(signsprite, spr_dw_fcastle_second_diner_sign_ja);
	}

	if (scr_flag_get_ext(1765, 0) == 1) {
		with (obj_savepoint)
			y -= 40;
	}

	with (obj_castlereflect_manager) {
		add_reflection(other.marker_table);
		substitute_sprite(4690, 688);

		if (other.npc_aqua != -4) {
			if (other.npc_terakota != -4) {
				add_reflection(other.npc_terakota.marker);
				add_reflection(other.npc_archer.marker);
				add_sprite_offset(6530, 0, -18);
				add_sprite_offset(752, -4, 0);
				add_sprite_offset(7120, 10, 0);
			}

			add_reflection(other.npc_aqua.marker);
			add_reflection(other.npc_mantis_left.marker);
			add_reflection(other.npc_mantis_right.marker);
			add_sprite_offset(3477, 0, 4);
			add_sprite_offset(2645, -1, 0);
		}
	}

	with (instance_create(440, 120, obj_reflection)) {
		sprite_index = spr_facade_diner_counter_short_reflection;
		scr_darksize();
	}

	if (!orange_talks)
		con = 2;

	if (global.flag[1455] >= 30) {
		layer_set_visible(layer_get_id("TILES_Long"), false);
		gm = scr_genmarker("solid");

		with (instance_create(gm.x, gm.y, obj_solidblocksized)) {
			image_xscale = 6;
			image_yscale = 3;
		}

		with (obj_doorAny) {
			if (x > 1040)
				x -= 280;
		}

		with (instance_create(0, 0, obj_camera_clamper)) {
			xmax = 400;
			image_xscale = 40;
			image_yscale = 20;
		}

		with (obj_plat_fusumawall) {
			if (x > 900)
				instance_destroy();
		}

		with (obj_solidblocksized_alt)
			x -= 160;

		with (obj_savepoint)
			x -= 160;

		with (marker_table)
			x -= 160;

		with (obj_mainchara) {
			if (x == xstart) {
				x -= 160;

				with (obj_caterpillarchara) {
					x -= 160;

					for (i = 0; i < 75; i += 1)
						array_set(remx, i, array_get(remx, i) - 160);
				}
			}
		}
	}

	with (obj_orange_puppet) {
		animinit = 0;
		puppetmovement = 3;
		preset = 0;

		with (puppet) {
			targx = 50;
			targy = 50;
			targxscale = 0.5;
			targyscale = 0.5;
			xscalelerp = 1/3;
			yscalelerp = 1/3;
			ylerp = 0.9;
			targangle = 0;
			anglelerp = 1/3;
		}

		if (other.con == 2)
			instance_destroy();
	}

	var gm = scr_genmarker("register_interact");

	with (instance_create(gm.x, gm.y, obj_interactable)) {
		manager = other;
		talked = 0;
		scr_spritematch(gm);
		visible = 0;

		on_interact = function() {
			if (talked) {
				var small_text = stringsetloc("I 'unno, could be one of your cool secrets?", "obj_dw_fcastle_second_diner_slash_Step_0_gml_115_0");
				scr_smallface(0, "susie", 7, "leftmid", "bottom", small_text);
				scr_speaker("susie");
				msgsetloc(0, "\\E7* Nice^1, Kris^1! This is fun!\\f0", "obj_dw_fcastle_second_diner_slash_Step_0_gml_118_0");
				scr_speaker("susie");
				msgsetloc(0, "\\ED* If blood tastes like pennies.../", "obj_dw_fcastle_second_diner_slash_Step_0_gml_120_0");
				msgnextloc("\\E8* Does Flowery pennies taste like Flowery's blood?/", "obj_dw_fcastle_second_diner_slash_Step_0_gml_121_0");
				msgnextloc("\\EK* ..^1. Ralsei?/", "obj_dw_fcastle_second_diner_slash_Step_0_gml_122_0");
				scr_anyface_next("ralsei", "o");
				msgnextloc("\\Eo* Wh..^1. why would I know?\\f0/%", "obj_dw_fcastle_second_diner_slash_Step_0_gml_124_0");
			} else {
				scr_speaker("no_name");
				msgsetloc(0, "* (You checked the register...)/", "obj_dw_fcastle_second_diner_slash_Step_0_gml_127_0");
				msgnextloc("* (It only contains Flowery pennies^1, which aren't worth anything.)/%", "obj_dw_fcastle_second_diner_slash_Step_0_gml_128_0");
			}

			global.interact = 1;
			talked = true;
			manager.myinteract = 3;
			d_make();
		};
	}

	if (global.flag[1455] < 100) {
		gm = scr_genmarker("plate_interact");

		with (instance_create(gm.x, gm.y, obj_interactable)) {
			manager = other;
			talked = 0;
			scr_spritematch(gm);
			visible = 0;

			on_interact = function() {
				if (talked) {
					scr_speaker("susie");
					msgsetloc(0, "\\E9* (Pffft^1. Kris totally thought it was a coin.)/", "obj_dw_fcastle_second_diner_slash_Step_0_gml_148_0");
					scr_anyface_next("ralsei", "2");
					msgnextloc("\\E2* (Heheh..^1. umm^1, Susie^1, let's not laugh!)/%", "obj_dw_fcastle_second_diner_slash_Step_0_gml_150_0");
				} else {
					scr_speaker("no_name");
					msgsetloc(0, "* (A round flat object^1. Without thinking^1, you touched it to collect it...)/", "obj_dw_fcastle_second_diner_slash_Step_0_gml_153_0");
					msgnextloc("* (..^1. but it's not a coin.)/%", "obj_dw_fcastle_second_diner_slash_Step_0_gml_154_0");
				}

				global.interact = 1;
				talked = true;
				manager.myinteract = 3;
				d_make();
			};
		}
	}

	gm = scr_genmarker("salt_interact");

	with (instance_create(gm.x, gm.y, obj_interactable)) {
		manager = other;
		talked = 0;
		scr_spritematch(gm);
		visible = 0;

		on_interact = function() {
			scr_speaker("no_name");
			msgsetloc(0, "* (A little saltnpepper.)/%", "obj_dw_fcastle_second_diner_slash_Step_0_gml_172_0");
			global.interact = 1;
			talked = true;
			manager.myinteract = 3;
			d_make();
		};
	}
}

if (con == 0 && scr_trigcheck("orangetalk")) {
	var str = stringsetloc("Y'know,#I'd be stronger#if I wasn't hungry!", "obj_dw_fcastle_second_diner_slash_Step_0_gml_183_0");
	var loc = findspriteinfo(spr_pt4, "DEBUG_ASSETS", #60BFFF);
	make_orange_bubble(str, undefined, undefined, loc);
	con = 1;

	with (obj_orange_puppet) {
		animinit = 0;
		puppetmovement = 3;
		preset = 1;

		with (puppet) {
			targx = 50;
			targy = 50;
			targxscale = 0.5;
			targyscale = 0.5;
			xscalelerp = 1/3;
			yscalelerp = 1/3;
			ylerp = 0.9;
			targangle = 0;
			anglelerp = 1/3;
		}
	}
}

if (instance_exists(npc_aqua)) {
	aquatimer++;

	if ((aquatimer % 60) == 1) {
		with (npc_aqua.marker) {
			scr_lerpvar("image_speed", 1, 0.1, 20);
			sprite_index = spr_enemy_aqua_spin;
		}

		with (npc_mantis_left.marker) {
			scr_delay_var("sprite_index", sprite_index, 20);
			scr_delay_var("image_speed", image_speed, 20);
			sprite_index = spr_mantis_dance;
			image_speed = 0.25;
			image_index = 0;
		}

		with (npc_mantis_right.marker) {
			scr_delay_var("sprite_index", sprite_index, 20);
			scr_delay_var("image_speed", image_speed, 20);
			sprite_index = spr_mantis_dance;
			image_speed = 0.25;
			image_index = 0;
		}
	}
}

if (archercon == 1) {
	archertimer++;

	if (archertimer == 1) {
		with (npc_archer.marker) {
			sprite_index = spr_archer_pot_attack_vertical;
			image_speed = 0;
			image_index = 0;
			snd_play(snd_noise);
			scr_lerpvar("image_index", 0, 2, 12);
		}
	}

	if (archertimer == 24) {
		with (npc_archer.marker) {
			snd_play(snd_swing);
			scr_lerpvar("image_index", 3, 4, 4);

			with (instance_create(x - 58, y, obj_marker)) {
				sprite_index = spr_pot_archer_arrow;
				image_angle = 90;
				vspeed = -12;
				scr_darksize();
				scr_doom(self, 18);
			}
		}
	}

	if (archertimer == 40) {
		archercon = 0;
		global.interact = 0;

		with (npc_archer.marker) {
			sprite_index = spr_archer_pot_idle;
			image_speed = 0.25;
		}
	}
}

if (myinteract == 3) {
	if (!d_ex()) {
		global.interact = 0;
		myinteract = 0;

		with (obj_mainchara)
			onebuffer = 5;
	}
}
