var justonewonthurt = stringsetloc("(Just one won't hurt, right?)", "obj_dw_garden_enemyrush_slash_Other_14_gml_4_0");
var justonewonthurtbox = [254, 76];

if (global.lang == "ja")
	justonewonthurtbox = [245, 70];

var flowerydollars = global.flag[1411];

with (treasure) {
	if (global.flag[1412] == 1) {
		if (scr_trigcheck("flowerydollars")) {
			global.interact = 1;
			global.flag[1412] = 2;
			scr_speaker("no_name");
			msgsetloc(0, "* (You realized that the dollars you took weren't Dark Dollars but actually Flowery Dollars.)/%", "obj_dw_garden_enemyrush_slash_Other_14_gml_18_0");
			d_make(undefined, undefined, undefined, 1);
			myinteract = 99.5;
		}
	}

	if (myinteract == 3) {
		snd_play(snd_locker);
		marker.image_index = 1;

		if (global.flag[1412] == 0) {
			global.interact = 1;
			global.flag[1412] = 1;
			myinteract = 10;
			subo = -4;
			money = -4;
			flowery = -4;
		} else {
			global.interact = 1;
			scr_speaker("no_name");
			msgsetloc(0, "* (You took another dollar from the box.)\\f0/%", "obj_dw_garden_enemyrush_slash_Other_14_gml_42_0");
			var smallfacetext = justonewonthurt;
			scr_smallface(0, 4723, 0, justonewonthurtbox[0], justonewonthurtbox[1], smallfacetext);

			with (subo)
				instance_destroy();

			d_make();
			myinteract = 98.95;
		}
	}

	if (myinteract == 10) {
		scr_speaker("flowery");
		msgsetloc(0, "\\E0\\V2* By the way^1, if you ever need to buy anything.../", "obj_dw_garden_enemyrush_slash_Other_14_gml_59_0");
		msgnextloc("\\E2\\VX* That box contains infinite money./", "obj_dw_garden_enemyrush_slash_Other_14_gml_60_0");
		msgnextloc("\\E0\\Vp* Just take what you please and live your dreams./", "obj_dw_garden_enemyrush_slash_Other_14_gml_61_0");
		scr_anyface_next("ralsei", "3");
		msgnextloc("\\E3* Infinite money!?/", "obj_dw_garden_enemyrush_slash_Other_14_gml_63_0");
		msgnextloc("\\EA* You..^1. you can't just do that!!\\f0/", "obj_dw_garden_enemyrush_slash_Other_14_gml_67_0");
		var sf = {
			x: 280,
			y: 66
		};

		if (global.lang == "ja") {
			sf = {
				x: 302,
				y: 70
			};
		}

		var smallfacetext = stringsetloc("Huh!? Why the hell not??", "obj_dw_garden_enemyrush_slash_Other_14_gml_71_0");
		scr_smallface(0, 4723, 0, sf.x, sf.y, smallfacetext);
		msgnextloc("\\ED* It's..^1. just..^1.\nit's going to ruin.../", "obj_dw_garden_enemyrush_slash_Other_14_gml_74_0");
		msgnextloc("\\EA* It's going to ruin\nthe economy!!!\\f1/", "obj_dw_garden_enemyrush_slash_Other_14_gml_75_0");
		sf = {
			x: 364,
			y: 76
		};

		if (global.lang == "ja") {
			sf = {
				x: 344,
				y: 70
			};
		}

		smallfacetext = stringsetloc("Oh $\\#&*!", "obj_dw_garden_enemyrush_slash_Other_14_gml_78_0");
		scr_smallface(1, 4723, 0, sf.x, sf.y, smallfacetext);
		scr_anyface_next("no_name", 0);
		smallfacetext = justonewonthurt;
		scr_smallface(2, 4723, 0, justonewonthurtbox[0], justonewonthurtbox[1], smallfacetext);
		msgnextloc("* (You took one dollar from the box.\\f2)/%", "obj_dw_garden_enemyrush_slash_Other_14_gml_84_0");
		d_make(1);
		myinteract = 11;
	}

	if (myinteract == 11 && d_ex()) {
		if (instance_exists(obj_writer)) {
			flowery = scr_marker_ext(scr_even(camerax() + 444), scr_even(cameray() + 322), spr_flowery_walk_downleft_jacket, 2, 2, undefined, undefined, undefined, obj_dialoguer.depth + 1);

			with (flowery)
				scr_lerpvar("y", y, (cameray() + 254) - 20, 8, -1, "out");

			myinteract = 12;
		}
	}

	if (myinteract == 12) {
		if (d_ex()) {
			if (scr_getmsgno_d() >= 1) {
				flowery.sprite_index = spr_flowery_shrug_downleft_jacket;
				flowery.y = (cameray() + 254) - 20;

				with (obj_lerpvar) {
					if (target == other.flowery)
						instance_destroy();
				}

				myinteract = 13;
			}
		} else {
			myinteract = 13;
		}
	}

	if (myinteract == 13) {
		if (d_ex()) {
			if (scr_getmsgno_d() >= 2) {
				flowery.sprite_index = spr_flowery_walk_right_jacket_hand_up;
				myinteract = 14;
			}
		} else {
			myinteract = 14;
		}
	}

	if (myinteract == 14) {
		if (d_ex()) {
			if (scr_getmsgno_d() >= 4) {
				with (flowery) {
					gravity = 1;
					scr_doom(id, 12);
				}

				myinteract = 15;
			}
		} else {
			myinteract = 15;
		}
	}

	if (myinteract == 15) {
		if (d_ex()) {
			if (instance_exists(obj_smallface)) {
				subo = scr_marker_ext(camerax() + 514, cameray() + 407, spr_dw_garden_enemyrush_susiemoney, undefined, undefined, undefined, undefined, undefined, obj_writer.depth - 1);
				myinteract = 16;
			}
		} else {
			myinteract = 16;
		}
	}

	if (myinteract == 16) {
		if (d_ex()) {
			if (scr_getmsgno_d() >= 7) {
				if (instance_exists(obj_smallface)) {
					sudrop = function() {
						if (i_ex(subo)) {
							subo.image_index = 1;
							snd_play(snd_wing);

							with (subo)
								scr_shakeobj();

							money = scr_marker(subo.x, subo.y, spr_dw_garden_enemyrush_justmoney);
							money.depth = subo.depth - 10;

							with (money) {
								for (var i = 0; i < 6; i++) {
									with (scr_marker_centered(x + 38, y + 39, 5849, 1, 1, random_range(0.1, 0.4), undefined, undefined, depth + 1)) {
										blend = c_black;
										direction = (160 - (i * 30)) + random_range(-12, 12);
										speed = random_range(4, 6);
										friction = 0.2;
										gravity = 0.35;
										scr_doom(id, 90);
									}
								}

								vspeed = -6;
								gravity = 1;
								scr_doom(id, 30);
							}
						}
					};

					scr_script_delayed(sudrop, 6);
					myinteract = 17;
				}
			}
		} else {
			myinteract = 17;
		}
	}

	if (myinteract == 17) {
		if (d_ex()) {
			if (scr_getmsgno_d() >= 8) {
				with (obj_marker_centerpoint) {
					if (sprite_index == spr_dw_garden_enemyrush_justdollars)
						instance_destroy();
				}

				with (money)
					instance_destroy();

				subo.visible = false;
				myinteract = 18;
			}

			marker.image_index = 1;
		} else {
			myinteract = 18;
			marker.image_index = 1;
		}
	}

	if (myinteract == 18) {
		if (d_ex()) {
			if (scr_getmsgno_d() >= 8) {
				if (i_ex(obj_smallface)) {
					subo.visible = true;
					subo.sprite_index = spr_dw_garden_enemyrush_susiemoneyonemore;
					myinteract = 19;
				}
			}

			marker.image_index = 1;
		} else {
			myinteract = 19;
			marker.image_index = 1;
		}
	}

	if (myinteract == 98.95) {
		if (d_ex()) {
			if (i_ex(obj_smallface)) {
				subo = scr_marker_ext(camerax() + 514, cameray() + 407, spr_dw_garden_enemyrush_susiemoneyonemore, undefined, undefined, undefined, undefined, undefined, obj_writer.depth - 1);
				myinteract = 19;
			}
		} else {
			myinteract = 99;
		}
	}

	if (myinteract == 19 && !d_ex())
		myinteract = 99;

	if ((myinteract == 99 || myinteract == 99.5) && !d_ex()) {
		with (subo)
			instance_destroy();

		with (obj_marker_centerpoint) {
			if (sprite_index == spr_dw_garden_enemyrush_justdollars)
				instance_destroy();
		}

		with (money)
			instance_destroy();

		marker.image_index = 0;

		if (myinteract == 99) {
			snd_play(snd_item);
			global.flag[1411]++;
		}

		myinteract = 0;
		global.interact = 0;
	}
}
