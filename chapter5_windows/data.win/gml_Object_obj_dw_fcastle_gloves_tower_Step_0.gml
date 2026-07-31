if (!init) {
	init = 1;

	if (global.flag[1455] >= 30) {
		with (obj_doorAny) {
			if (doorRoom == room_dw_fcastle_second_diner)
				doorEntrance = 9;
		}
	}

	if (global.flag[1455] >= 29) {
		with (obj_orange_puppet)
			instance_destroy();
	}

	if (bubble_con == 0) {
		with (obj_orange_puppet)
			visible = false;
	} else if (is_proud) {
		with (obj_orange_puppet) {
			visible = true;
			image_alpha = 0;

			with (puppet) {
				x = 108;
				y = 150;
				image_xscale = 0.28;
				image_yscale = 0.2;
				angle = 8;
				targx = 108;
				targy = 126;
				targxscale = 0.25;
				targyscale = 0.25;
				targangle = 0;
				xscalelerp = 0.12;
				yscalelerp = 0.5;
			}

			animinit = 0;
			puppetmovement = 2;
			preset = 11;
		}
	} else {
		with (obj_orange_puppet) {
			visible = true;
			image_alpha = 0;

			with (puppet) {
				x = 20;
				y = 220;
				targx = 120;
				targy = 84;
				targxscale = 0.35;
				targyscale = 0.4;
				targangle = -20;
				xscalelerp = 0.2;
				yscalelerp = 0.2;
			}

			animinit = 0;
			puppetmovement = 2;
			preset = 8;
		}
	}

	with (obj_plat_lantern) {
		on_destroy = function() {
			with (obj_dw_fcastle_gloves_tower) {
				if (other.y < 1500) {
					top_lanterns_destroyed++;
					scr_flag_set_ext(1320, TOP_LANTERNS_BIT, top_lanterns_destroyed, 3);
				}
			}
		};
	}
}

if (bubble_con == 0 && scr_trigcheck_ext("bubble_part_1", 912)) {
	if (!made_trigger) {
		made_trigger = true;

		with (obj_trigger) {
			var newtrigger = instance_create(bbox_right, bbox_top, object_index);
			newtrigger.extflag = "orange_1";
			newtrigger.image_xscale = image_xscale;
			newtrigger.image_yscale = image_yscale;
		}
	}

	with (obj_orange_puppet) {
		visible = true;
		image_alpha = 0;

		with (puppet) {
			x = 20;
			y = 220;
			targx = 120;
			targy = 84;
			targxscale = 0.35;
			targyscale = 0.4;
			targangle = -20;
			xscalelerp = 0.2;
			yscalelerp = 0.2;
		}

		animinit = 0;
		puppetmovement = 2;
		preset = 8;
	}

	var str = stringsetloc("Guys, my gloves#aren't EASY!", "obj_dw_fcastle_gloves_tower_slash_Step_0_gml_80_0");
	make_orange_bubble(str);
	bubble_con = 1;
	scr_flag_set_ext(1320, BUBBLE_BIT, 1, 3);
}

if (bubble_con == 1) {
	if (deflected_glove_con == 0 && deflected_glove_count > 0) {
		var str = stringsetloc("Well you're not#supposed to#DEFLECT them!", "obj_dw_fcastle_gloves_tower_slash_Step_0_gml_90_0");
		make_orange_bubble(str);
		deflected_glove_con = 1;

		with (obj_orange_puppet) {
			visible = true;

			with (puppet) {
				x = 120;
				y = 82;
				image_xscale = 0.35;
				image_yscale = 0.4;
				angle = -20;
				targx = 100;
				targy = 118;
				targxscale = 0.35;
				targyscale = 0.28;
				targangle = 0;
				xscalelerp = 0.2;
				yscalelerp = 0.2;
			}

			animinit = 0;
			puppetmovement = 2;
			preset = 9;
		}
	}

	if (scr_trigcheck_ext("bubble_part_2", 912)) {
		bubble_con = 2;
		var str = stringsetloc("Just!#STAND STILL!", "obj_dw_fcastle_gloves_tower_slash_Step_0_gml_123_0");
		make_orange_bubble(str);
		deflected_glove_count = 0;
		scr_flag_set_ext(1320, BUBBLE_BIT, 2, 3);

		with (obj_orange_puppet) {
			visible = true;

			with (puppet) {
				x = 120;
				y = 82;
				image_xscale = 0.35;
				image_yscale = 0.4;
				angle = -20;
				targx = 120;
				targy = 85;
				targxscale = 0.35;
				targyscale = 0.38;
				targangle = -12;
				xscalelerp = 0.2;
				yscalelerp = 0.2;
			}

			animinit = 0;
			puppetmovement = 2;
			preset = 7;
		}
	}
}

if (bubble_con == 2) {
	if (deflected_glove_con == 1 && deflected_glove_count > 0 && !is_proud) {
		deflected_glove_con = 2;
		var str = stringsetloc("That's cheating!!#I'm gonna tell!!", "obj_dw_fcastle_gloves_tower_slash_Step_0_gml_163_0");
		make_orange_bubble(str);

		with (obj_orange_puppet) {
			visible = true;

			with (puppet) {
				x = 120;
				y = 82;
				image_xscale = 0.55;
				image_yscale = 0.5;
				angle = -20;
				targx = 120;
				targy = 95;
				targxscale = 0.35;
				targyscale = 0.35;
				targangle = -12;
				xscalelerp = 0.12;
				yscalelerp = 0.12;
			}

			animinit = 0;
			puppetmovement = 2;
			preset = 4;
		}
	}

	if (!is_proud && instance_exists(obj_plat_player) && obj_plat_player.hurt) {
		is_proud = true;
		scr_flag_set_ext(1320, PROUD_BIT, 1, 1);
		var str = stringsetloc("SEE?#It's ACTUALLY hard,#right?", "obj_dw_fcastle_gloves_tower_slash_Step_0_gml_198_0");
		make_orange_bubble(str);

		with (obj_orange_puppet) {
			visible = true;

			with (puppet) {
				x = 120;
				y = 100;
				image_xscale = 0.35;
				image_yscale = 0.5;
				angle = -20;
				targx = 130;
				targy = 89;
				targxscale = 0.35;
				targyscale = 0.35;
				targangle = -28;
				xscalelerp = 0.12;
				yscalelerp = 0.5;
			}

			animinit = 0;
			puppetmovement = 2;
			preset = 3;
		}
	}

	if (scr_trigcheck_ext("bubble_part_3", 912)) {
		bubble_con = 3;
		scr_flag_set_ext(1320, BUBBLE_BIT, 3, 3);

		if (is_proud) {
			var str = stringsetloc("Ha! BLUE told me#my bullets#are good!", "obj_dw_fcastle_gloves_tower_slash_Step_0_gml_234_0");
			make_orange_bubble(str);

			with (obj_orange_puppet) {
				visible = true;

				with (puppet) {
					x = 108;
					y = 150;
					image_xscale = 0.28;
					image_yscale = 0.2;
					angle = 8;
					targx = 108;
					targy = 126;
					targxscale = 0.25;
					targyscale = 0.25;
					targangle = 0;
					xscalelerp = 0.12;
					yscalelerp = 0.5;
				}

				animinit = 0;
				puppetmovement = 2;
				preset = 11;
			}
		} else {
			var str = stringsetloc("B... Blue says#my bullets#are good...!", "obj_dw_fcastle_gloves_tower_slash_Step_0_gml_265_0");
			make_orange_bubble(str);

			with (obj_orange_puppet) {
				visible = true;

				with (puppet) {
					x = 100;
					y = 120;
					image_xscale = 0.35;
					image_yscale = 0.35;
					angle = 24;
					targx = 120;
					targy = 120;
					targxscale = 0.25;
					targyscale = 0.25;
					targangle = 0;
					xscalelerp = 0.3;
					yscalelerp = 0.3;
				}

				animinit = 0;
				puppetmovement = 2;
				preset = 10;
			}
		}
	}
}

if (bubble_con == 3) {
	if (top_lanterns_destroyed == 4) {
		scr_flag_set_ext(1320, BUBBLE_BIT, 4, 3);
		scr_flag_set_ext(1320, 7, 1, 1);
		bubble_con = 4;
		scr_flag_set_ext(1320, PROUD_BIT, 0, 1);
		var str = stringsetloc("STOP DEFLECTING!!#I'M GONNA TELL FLOWERY#YOU'RE DEFLECTING!!!", "obj_dw_fcastle_gloves_tower_slash_Step_0_gml_306_0");
		make_orange_bubble(str);

		with (obj_orange_puppet) {
			visible = true;

			with (puppet) {
				x = 154;
				y = 80;
				image_xscale = 0.45;
				image_yscale = 0.45;
				angle = -40;
				targx = 154;
				targy = 68;
				targxscale = 0.45;
				targyscale = 0.45;
				targangle = -40;
				xscalelerp = 0.3;
				yscalelerp = 0.3;
			}

			animinit = 0;
			puppetmovement = 2;
			preset = 1;
		}
	}
}

if (scr_flag_get_ext(1320, 8, 1) == 1) {
	with (obj_plat_cam_clampzone) {
		if (extflag == "breakadjust")
			xmax = -4;
	}

	fusuma_broken = true;
}

with (orange_bubble) {
	if (instance_exists(obj_plat_player)) {
		if (!active) {
			if (obj_plat_player.y <= y)
				active = true;
		}

		if (active) {
			if (obj_plat_player.y > (y + 60)) {
				killtimer++;

				if (killtimer >= 30)
					instance_destroy();
			} else {
				killtimer = 0;
			}
		}
	}
}
