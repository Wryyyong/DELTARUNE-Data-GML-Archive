if (!init) {
	init = 1;

	if (global.flag[1454] >= 100) {
		scr_musicer("wind_highplace.ogg");

		with (obj_camera_clamper) {
			if (y < -100)
				y = 0;
		}

		with (obj_doorAny) {
			if (doorEntrance == 2) {
				doorEntrance = 9;
				x += 800;
			}

			if (doorEntrance == 4)
				x -= 800;
		}

		var gm = scr_genmarker("savepoint");
		var diffx = 0;
		var diffy = 0;

		with (obj_savepoint) {
			diffx = gm.x - x;
			diffy = gm.y - y;
			x += diffx;
			y += diffy;
			scr_depth(self);
		}

		with (obj_mainchara) {
			if (x == xstart) {
				x += diffx;
				y += diffy;

				with (obj_caterpillarchara) {
					x += diffx;
					y += diffy;

					for (i = 0; i < 75; i += 1) {
						array_set(remx, i, array_get(remx, i) + diffx);
						array_set(remy, i, array_get(remy, i) + diffy);
					}
				}
			}
		}
	}

	with (obj_custom_interactable_solid) {
		stairs_event = function() {
			var _flagval = scr_flag_get(1871);
			myinteract = 3;
			global.interact = 1;

			if (_flagval == 0) {
				scr_speaker("no_name");
				msgsetloc(0, "* (..^1. you try to climb the stairs...)/", "obj_dw_fcastle_onsen_slash_Step_0_gml_63_0");
				msgnextloc("* (It's not stairs.)/%", "obj_dw_fcastle_onsen_slash_Step_0_gml_64_0");
			} else {
				scr_speaker("susie");
				msgsetloc(0, "\\E9* (Pfft^1, Kris thought it was stairs.)/%", "obj_dw_fcastle_onsen_slash_Step_0_gml_69_0");
			}

			mydialoguer = instance_create(0, 0, obj_dialoguer);
			scr_flag_set(1871, 1);
		};

		trigger_event = method(id, stairs_event);
	}

	bath_inspect = instance_create(1960, 240, obj_custom_interactable_solid);
	bath_inspect.image_yscale = 320;
	bath_inspect.image_xscale = 320;

	if (npc_seth != -4) {
		bath_inspect.x += 80;
		bath_inspect.image_xscale -= 80;
	}

	bath_inspect.talks = 0;

	bath_inspect_trigger = function() {
		myinteract = 3;
		global.interact = 1;

		if (scr_flag_get(1775) == 0) {
			scr_flag_set(1775, 1);
			scr_speaker("ralsei");
			msgsetloc(0, "\\E2* Umm^1, this is where I was taking a bath.../", "obj_dw_fcastle_onsen_slash_Step_0_gml_100_0");
			scr_anyface_next("susie", "2");
			var sustring = stringsetloc("Why do you know the word \"consomme?\"", "obj_dw_fcastle_onsen_slash_Step_0_gml_102_0");
			scr_smallface(0, "ralsei", 50, 190, "bottom", sustring);
			msgnextloc("\\E2* Gross^1. Nerd consomay.\\f0/%", "obj_dw_fcastle_onsen_slash_Step_0_gml_104_0");
		} else {
			scr_speaker("none");
			msgsetloc(0, "* (A hot spring bath^1. The drain is nice and clean.)/%", "obj_dw_fcastle_onsen_slash_Step_0_gml_109_0");
		}

		mydialoguer = instance_create(0, 0, obj_dialoguer);
	};

	bath_inspect.trigger_event = method(bath_inspect.id, bath_inspect_trigger);
}
