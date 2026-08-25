var _phase = phase;

with (yellowdoor) {
	with (npc) {
		if (myinteract == 3) {
			global.interact = 1;
			scr_speaker("no_name");
			var line1 = stringsetloc("* (The door is locked with a \\cYyellow keyhole\\cW.)/", "obj_dw_fcastle_sandtrap_slash_Other_11_gml_13_0");
			msgset(0, line1);
			scr_anyface_next("ralsei", "M");
			msgnextloc("\\EM* Umm^1, guess we need another one of Yellow's keys.../", "obj_dw_fcastle_sandtrap_slash_Other_11_gml_16_0");
			scr_anyface_next("susie", "C");
			msgnextloc("\\EC* Yeah.../%", "obj_dw_fcastle_sandtrap_slash_Other_11_gml_18_0");

			if (talked) {
				scr_speaker("no_name");
				msgset(0, line1 + "%");
			}

			d_make();
			myinteract = 999;
			talked++;
		}

		if (myinteract == 999 && !d_ex()) {
			myinteract = 0;
			global.interact = 0;
		}
	}
}

with (sign1) {
	if (myinteract == 3) {
		var ver = 0;

		if (!talked)
			ver = 1;

		if (global.flag[1454] >= 70)
			ver = 0;

		global.interact = 1;
		scr_speaker("no_name");
		var terminator = "%";

		if (ver == 1)
			terminator = "";

		msgsetsubloc(0, "* (This is YELLOW's turf. Anything you find might be used as EVIDENCE of JUSTICE.)/~1", terminator, "obj_dw_fcastle_sandtrap_slash_Other_11_gml_55_0");

		if (ver == 1) {
			scr_anyface_next("ralsei", "L");
			msgnextloc("\\EL* (What does that mean?)/", "obj_dw_fcastle_sandtrap_slash_Other_11_gml_60_0");
			scr_anyface_next("susie", "C");
			msgnextloc("\\EC* (Maybe we should get some stuff as an allabye?)/%", "obj_dw_fcastle_sandtrap_slash_Other_11_gml_62_0");
		}

		d_make();
		talked++;
		myinteract = 999;
	}

	if (myinteract == 999 && !d_ex()) {
		myinteract = 0;
		global.interact = 0;
	}
}

with (sign2) {
	if (myinteract == 3) {
		global.interact = 1;
		scr_speaker("no_name");
		msgsetloc(0, "* Asgore's special hot sand bath./", "obj_dw_fcastle_sandtrap_slash_Other_11_gml_82_0");
		msgnextloc("* Before punishing your enemies^1, take a load off^1, tiger./%", "obj_dw_fcastle_sandtrap_slash_Other_11_gml_83_0");
		d_make();
		myinteract = 999;
	}

	if (myinteract == 999 && !d_ex()) {
		myinteract = 0;
		global.interact = 0;
	}
}

with (bootoil) {
	if (myinteract == 3) {
		if (!scr_keyitemcheck(22)) {
			global.interact = 1;
			scr_speaker("no_name");
			msgsetloc(0, "* (It's BootOil.)/", "obj_dw_fcastle_sandtrap_slash_Other_11_gml_103_0");
			msgnextloc("* (BootOil was added to your EVIDENCE.)/%", "obj_dw_fcastle_sandtrap_slash_Other_11_gml_104_0");
			d_make();
			myinteract = 999;
		}
	}

	if (myinteract == 999 && !d_ex()) {
		scr_keyitemget(22);
		snd_play(snd_item);
		myinteract = 0;
		global.interact = 0;

		with (marker)
			instance_destroy();

		instance_destroy();
	}
}

with (redsplatter) {
	if (myinteract == 3) {
		if (!scr_keyitemcheck(23)) {
			global.interact = 1;
			scr_speaker("no_name");
			msgsetloc(0, "* (It's some kind of red splatter...)/", "obj_dw_fcastle_sandtrap_slash_Other_11_gml_130_0");
			msgnextloc("* (RedSplatter was added to your EVIDENCE.)/%", "obj_dw_fcastle_sandtrap_slash_Other_11_gml_131_0");
			d_make();
			myinteract = 999;
		}
	}

	if (myinteract == 999 && !d_ex()) {
		scr_keyitemget(23);
		snd_play(snd_item);
		myinteract = 9999;
		global.interact = 0;

		with (shine)
			x = room_width * 4;
	}
}

with (yellowhat_flyaway) {
	if (myinteract == 3) {
		global.interact = 1;
		scr_speaker("no_name");
		msgsetloc(0, "* (Thar she blows...)/%", "obj_dw_fcastle_sandtrap_slash_Other_11_gml_152_0");
		d_make();
		myinteract = 999;
	}

	if (myinteract == 999 && !d_ex()) {
		myinteract = 0;
		global.interact = 0;
	}

	if (myinteract == 0 && x > room_width) {
		scr_debug_print("gone");
		instance_destroy();
	}
}

with (floradinn) {
	if (myinteract == 3) {
		issolid = false;
		global.interact = 1;

		if (talked) {
			scr_speaker("no_name");
			msgsetloc(0, "* I'm not a strong boy^1. Don't treat me like one of your items./%", "obj_dw_fcastle_sandtrap_slash_Other_11_gml_177_0");
			d_make();
			myinteract = 999;
		} else {
			myinteract = 10;
		}

		if (_phase == 4) {
			if (talked) {
				scr_speaker("no_name");
				msgsetloc(0, "* I can be a strong boy.../%", "obj_dw_fcastle_sandtrap_slash_Other_11_gml_191_0");
			} else {
				scr_speaker("no_name");
				msgsetloc(0, "* I changed my mind^1. I'm ready to be evidence now./", "obj_dw_fcastle_sandtrap_slash_Other_11_gml_196_0");
				scr_anyface_next("ralsei", "K");
				msgnextloc("\\EK* We don't need that anymore./", "obj_dw_fcastle_sandtrap_slash_Other_11_gml_198_0");
				scr_anyface_next("no_name", 0);
				msgnextloc("* So everything goes on YOUR schedule^1, huh?/%", "obj_dw_fcastle_sandtrap_slash_Other_11_gml_200_0");
				scr_msgno_func(4, function() {
					with (obj_dw_fcastle_sandtrap) {
						with (floradinn) {
							with (marker) {
								scr_shakeobj();
								snd_play(snd_wing);
								sprite_index = spr_floradin_disappointed;
							}
						}
					}
				});
			}

			d_make();
			myinteract = 999;
		}

		talked++;
	}

	if (myinteract == 10) {
		marker.xstart = marker.x;
		marker.ystart = marker.y;
		marker.memdepth = depth;
		scr_cutscene_make();
		scr_maincharacters_actors();
		var su1 = su_actor;
		var loc = findspriteinfo_all(579, "npcs", 6696038);
		var dist = [];
		var ind = 0;

		for (var i = 0; i < array_length(loc); i++) {
			with (su_actor) {
				if (place_meeting(loc[i].x, loc[i].y, obj_mainchara))
					loc[i].x = room_width;
			}

			array_push(dist, point_distance(su1.x, su1.y, loc[i].x, loc[i].y));
		}

		for (var i = 0; i < array_length(dist); i++) {
			if (dist[ind] > dist[i])
				ind = i;
		}

		var su2 = loc[ind];
		c_speaker("no_name");
		c_msgsetloc(0, "* Green was gonna make a delicious hot snack^1, but never delivered.../", "obj_dw_fcastle_sandtrap_slash_Other_11_gml_249_0");
		c_facenext("susie", "B");
		c_msgnextloc("\\EB* Sounds like evidence.../%", "obj_dw_fcastle_sandtrap_slash_Other_11_gml_251_0");
		c_talk();
		c_customfunc(function() {
			marker.image_speed = 0.25;
		});
		c_wait_box_end(0);
		c_customfunc(function() {
			marker.image_speed = 0;
			marker.image_index = 0;
		});
		c_wait_talk();
		c_sel(su);
		var suwait = scr_returnwait_instance(su1, su2, 8);
		c_walkto(su2, suwait);
		c_wait(suwait + 1);
		c_sprite_set(su, 7325);
		c_customfunc(function() {
			su_actor.x = round(su_actor.x);
			su_actor.y = round(su_actor.y);
			marker.x = su_actor.x - 14;
			marker.y = su_actor.y - 54;
			marker.sprite_index = spr_floradin_disappointed;
			marker.depth = su_actor.depth - 100;
			snd_play(snd_grab);
			scr_shakeobj(su_actor);
			scr_shakeobj(marker);
		});
		c_wait(15);
		c_speaker("no_name");
		c_msgsetloc(0, "* (Floradinn was added to your...)/", "obj_dw_fcastle_sandtrap_slash_Other_11_gml_285_0");
		c_msgfunc(function() {
			snd_play(snd_item);
		});
		c_msgnextloc("* Hey^1, not me^1! Not ME!!/%", "obj_dw_fcastle_sandtrap_slash_Other_11_gml_288_0");
		c_msgfunc(function() {
			scr_shakeobj(marker);
			snd_play(snd_wing);
		});
		c_talk_wait();
		c_wait(5);
		c_customfunc(function() {
			with (marker) {
				setxy(xstart, ystart);
				scr_depth();
				sprite_index = spr_enemy_floradin;
				image_index = 0;
				snd_play(snd_item, undefined, 0.8);
			}
		});
		c_sel(su);
		c_facing("d");
		c_actortokris();
		c_actortocaterpillar();
		c_terminatekillactors();
		myinteract = 11;
	}

	if (myinteract == 11 && !instance_exists(obj_cutscene_master))
		myinteract = 999;

	if (myinteract > 900 && d_ex()) {
		var trig = 0;

		if (!i_ex(obj_writer))
			trig = 1;

		with (obj_writer) {
			if (halt)
				trig = 1;

			if (scr_getmsgno() != 0 && scr_getmsgno() != 5)
				trig = 1;
		}

		if (!trig)
			marker.image_index += 0.25;
	}

	if (myinteract == 999 && !d_ex()) {
		myinteract = 0;
		marker.image_index = 0;
		global.interact = 0;
	}
}

with (yellowshred) {
	if (myinteract == 3) {
		if (!scr_keyitemcheck(21)) {
			global.interact = 1;
			scr_speaker("no_name");
			msgsetloc(0, "* (...^1? There's something here.)/", "obj_dw_fcastle_sandtrap_slash_Other_11_gml_348_0");
			msgnextloc("* (YellowShred was added to your EVIDENCE.)/%", "obj_dw_fcastle_sandtrap_slash_Other_11_gml_349_0");
			d_make();
			myinteract = 999;

			with (marker)
				scr_lerpvar("shine_alpha", 1, 0, 15);
		}
	}

	if (myinteract == 999 && !d_ex()) {
		x = room_width * 4;
		scr_keyitemget(21);
		snd_play(snd_item);
		myinteract = 0;
		global.interact = 0;
	}
}

with (firepit) {
	if (myinteract == 3) {
		global.interact = 1;
		scr_speaker("no_name");
		msgsetloc(0, "* (A smoldering fire pit.)/%", "obj_dw_fcastle_sandtrap_slash_Other_11_gml_373_0");
		d_make();
		myinteract = 999;
	}

	if (myinteract == 999 && !d_ex()) {
		myinteract = 0;
		global.interact = 0;
	}
}

with (sheary) {
	with (marker)
		image_index += (1/3);

	if (myinteract == 3) {
		global.interact = 1;
		scr_speaker("no_name");
		msgsetloc(0, "* (A smoldering fire pit.)/%", "obj_dw_fcastle_sandtrap_slash_Other_11_gml_393_0");

		if (!scr_keyitemcheck(20)) {
			scr_speaker("no_name");
			msgsetloc(0, "* My scissors-stolen.../", "obj_dw_fcastle_sandtrap_slash_Other_11_gml_397_0");
			msgnextloc("* Stolen-scissors.../%", "obj_dw_fcastle_sandtrap_slash_Other_11_gml_398_0");
		} else {
			scr_speaker("no_name");
			msgsetloc(0, "* Those scissors are my-scissors.../", "obj_dw_fcastle_sandtrap_slash_Other_11_gml_403_0");
			msgnextloc("* I don't want them^1, they're stolen./", "obj_dw_fcastle_sandtrap_slash_Other_11_gml_404_0");
			msgnextloc("* Keep them as EVIDENCE./%", "obj_dw_fcastle_sandtrap_slash_Other_11_gml_405_0");
		}

		if (_phase == 4) {
			scr_speaker("no_name");
			msgsetloc(0, "* (Sheary got her scissors back..^1. but realized...)/", "obj_dw_fcastle_sandtrap_slash_Other_11_gml_411_0");
			msgnextloc("* (She never needed them in the first place...)/%", "obj_dw_fcastle_sandtrap_slash_Other_11_gml_412_0");

			if (talked) {
				scr_speaker("no_name");
				msgsetloc(0, "* (She continues to try to cut the water to no avail.)/%", "obj_dw_fcastle_sandtrap_slash_Other_11_gml_417_0");
			}
		}

		d_make();
		myinteract = 999;
		talked++;
	}

	if (myinteract == 999 && !d_ex()) {
		myinteract = 0;
		global.interact = 0;
	}
}

with (aquashine) {
	if (myinteract == 3) {
		global.interact = 1;
		global.facing = 1;
		instance_create(0, 0, obj_dw_fcastle_sandtrap_greenaqua);

		with (marker)
			scr_lerpvar("image_alpha", 1, 0, 6);

		scr_doom(id, 12);
		myinteract = 99;
	}
}

with (aquasplash) {
	if (myinteract == 3) {
		global.interact = 1;
		scr_miniface_init_flowers();
		scr_speaker("aqua");
		msgsetsubloc(0, "~1* Uuu^1! My color changed^1! Does~2my name change^1, too!?/%", (global.lang == "ja") ? "\\m0\t\t\t" : "\\m0\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_sandtrap_slash_Other_11_gml_454_0");
		d_make();
		myinteract = 999;
	}

	if (myinteract == 999 && !d_ex()) {
		myinteract = 0;
		global.interact = 0;
	}
}
