if (global.plot == 210) {
	var triggable = false;
	var trigd = false;

	with (bushesNPC) {
		if (myinteract == 0)
			triggable = true;
	}

	for (var i = 0; i < array_length(bushesTrigs); i++) {
		with (bushesTrigs[i]) {
			if (triggable) {
				if (myinteract == 3)
					trigd = true;
				else
					myinteract = 0;
			}
		}
	}

	with (bushesNPC) {
		if (trigd)
			myinteract = 3;

		if (myinteract == 3) {
			global.interact = 1;
			var skip = false;

			if (talked)
				skip = true;

			scr_speaker("no_name");
			msgsetloc(0, "* (It's a conveniently or inconveniently shaped plant.)/", "obj_dw_garden_meetflowery_slash_Step_0_gml_30_0");

			if (!skip) {
				scr_anyface_next("susie", "1");
				msgnextloc("\\E1* Dunno how^1, but that jerk made these grow on us.../", "obj_dw_garden_meetflowery_slash_Step_0_gml_34_0");
			}

			var option1 = stringsetloc("#Cut Susie's", "obj_dw_garden_meetflowery_slash_Step_0_gml_37_0");
			var option2 = stringsetloc("#Cut your own", "obj_dw_garden_meetflowery_slash_Step_0_gml_38_0");
			var option3 = stringsetloc("Leave them alone", "obj_dw_garden_meetflowery_slash_Step_0_gml_39_0");
			scr_readychoicer(option1, option2, option3);
			talked++;
			d_make();
			myinteract = 4;
		}

		if (myinteract == 4 && global.choice != -1) {
			if (global.choice == 0) {
				k_d(1);

				if (susie == 0) {
					scr_speaker("no_name");
					msgsetloc(0, "* (You cut around the face of the Susie plant to give it more prominent lips.)/", "obj_dw_garden_meetflowery_slash_Step_0_gml_54_0");
					scr_anyface_next("susie", 0);
					msgnextloc("\\E0* .../", "obj_dw_garden_meetflowery_slash_Step_0_gml_56_0");
					msgnextloc("\\E0* Don't point those out^1, dumbass.../%", "obj_dw_garden_meetflowery_slash_Step_0_gml_57_0");
					susie++;
					d_make();
					myinteract = 99.1;
				} else {
					scr_speaker("susie");
					msgsetloc(0, "\\EM* Stop being stupid and let's go./%", "obj_dw_garden_meetflowery_slash_Step_0_gml_65_0");
					susie++;
					d_make();
					myinteract = 99;
				}
			}

			if (global.choice == 1) {
				k_d(1);
				scr_speaker("susie");
				msgsetloc(0, "\\E5* Hey^1, don't cut it in half^1, dumbass!/", "obj_dw_garden_meetflowery_slash_Step_0_gml_76_0");
				msgnextloc("\\ES* ..^1. even if it just looks like you^1, I'd feel kinda bad./%", "obj_dw_garden_meetflowery_slash_Step_0_gml_77_0");
				yours++;
				d_make();
				myinteract = 99;
			}

			if (global.choice == 2) {
				k_d();
				myinteract = 99;
			}
		}

		if (myinteract == 99.1) {
			if (d_ex()) {
				scr_msgno_func(0, function() {
					with (obj_marker) {
						if (sprite_index == spr_susie_bush) {
							snd_play(snd_item);
							sprite_index = spr_susie_bush_lips;
						}
					}
				}, 1);

				if (scr_getmsgno_d() == 2)
					global.fe = 9998;

				if (scr_getmsgno_d() == 3)
					global.fe = 9997;
			} else {
				myinteract = 99;
			}
		}

		if (myinteract == 99 && !d_ex()) {
			global.interact = 0;
			myinteract = 0;

			for (var i = 0; i < array_length(other.bushesTrigs); i++) {
				with (other.bushesTrigs[i])
					myinteract = 0;
			}
		}
	}
}
