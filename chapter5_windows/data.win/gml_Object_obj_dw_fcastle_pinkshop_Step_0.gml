scr_populatechars();

for (var i = 0; i < flowercount; i++) {
	with (flower[i]) {
		var onstep = false;

		with (trig) {
			if (place_meeting(x, y, obj_mainchara))
				onstep = 1;
		}

		var _bought = bought;

		if (bought)
			onstep = false;

		if (onstep)
			vis++;
		else
			vis--;

		var maxvis = 20;
		vis = clamp(vis, 0, maxvis);
		marker.image_alpha = lerp_out_cubic(0, 1, vis / maxvis);

		if (floorspotlightinit == false) {
			floorspotlight.x = marker.x + floorspotlight.xoff;
			floorspotlight.y = marker.y + floorspotlight.yoff;
			floorspotlightinit = true;
		}

		with (podium) {
			if (!_bought) {
				siner++;
				item.x = x + 20;
				item.y = (y - 48) + (sin(siner / 8) * 2);
			}

			item.image_alpha = lerp(item.image_alpha, !_bought, 1/3);
			glow.x = x + 20;
			glow.y = y - 8 - 14;
			glow.image_xscale = 0.9;
			glow.image_yscale = 0.6;
			var targglow = ((sin(siner / 30) * 0.125) + 0.18 + (onstep * 0.35)) * !_bought;
			glow.image_alpha = lerp(glow.image_alpha, targglow, 0.125);
		}
	}
}

var buythisstring = stringsetsubloc("* Buy this for ~1 Flowery Dollars and ~2 Pink Coins?/", flowercost, pinkcost, "obj_dw_fcastle_pinkshop_slash_Step_0_gml_61_0");
var opt1 = stringsetloc("Buy", "obj_dw_fcastle_pinkshop_slash_Step_0_gml_62_0");
var opt2 = stringsetloc("Do Not Buy", "obj_dw_fcastle_pinkshop_slash_Step_0_gml_63_0");

with (aqua) {
	with (podium) {
		if (other.bought)
			myinteract = -99;

		if (myinteract == 3) {
			global.interact = 1;

			if (other.marker.image_alpha > 0.8) {
				myinteract = 4;
				scr_speaker("aqua");
				msgsetsubloc(0, "~1* You'll pick me^1, right^1? Right?/", (global.lang == "ja") ? "\\m0\t\t\t" : "\\m0\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_pinkshop_slash_Step_0_gml_76_0");
				scr_anyface_next("no_name", 0);
				msgnextloc("* \"AquaKnife\" - A weapon for Kris^1. It will be easier to get critical hits./", "obj_dw_fcastle_pinkshop_slash_Step_0_gml_78_0");
				msgnext(buythisstring);
				scr_readychoicer(opt1, opt2);

				with (obj_dw_fcastle_pinkshop)
					menupopup(3);

				d_make(1);
			}
		}

		if (myinteract == 4 && global.choice != -1) {
			if (global.choice == 0) {
				var ind = other.myindex;

				with (obj_dw_fcastle_pinkshop)
					trytobuy(ind);

				myinteract = 99;
			}

			if (global.choice == 1) {
				k_d();
				myinteract = 0;
				global.interact = 0;
			}
		}
	}
}

with (seth) {
	with (podium) {
		if (other.bought)
			myinteract = -99;

		if (myinteract == 3) {
			global.interact = 1;

			if (other.marker.image_alpha > 0.8) {
				myinteract = 4;
				scr_speaker("seth");
				msgsetsubloc(0, "~1* You're going to need my~2tactics!/", (global.lang == "ja") ? "\\m1\t\t\t" : "\\m1\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_pinkshop_slash_Step_0_gml_114_0");
				scr_anyface_next("no_name", 0);
				msgnextloc("* \"SethSpecs\" - Armor^1. Be invulnerable longer after taking damage./", "obj_dw_fcastle_pinkshop_slash_Step_0_gml_116_0");
				msgnext(buythisstring);
				scr_readychoicer(opt1, opt2);

				with (obj_dw_fcastle_pinkshop)
					menupopup(3);

				d_make(1);
			}
		}

		if (myinteract == 4 && global.choice != -1) {
			if (global.choice == 0) {
				var ind = other.myindex;

				with (obj_dw_fcastle_pinkshop)
					trytobuy(ind);

				myinteract = 99;
			}

			if (global.choice == 1) {
				k_d();
				myinteract = 0;
				global.interact = 0;
			}
		}
	}
}

with (blue) {
	with (podium) {
		if (other.bought)
			myinteract = -99;

		if (myinteract == 3) {
			global.interact = 1;

			if (other.marker.image_alpha > 0.8) {
				myinteract = 4;
				scr_speaker("blue");
				msgsetsubloc(0, "~1* Let the path of love~2walk easy.../", (global.lang == "ja") ? "\\m5\t\t\t" : "\\m5\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_pinkshop_slash_Step_0_gml_152_0");
				scr_anyface_next("no_name", 0);
				msgnextloc("* \"BlueShoes\" - A weapon for Ralsei^1. Pacify will cost 0 TP./", "obj_dw_fcastle_pinkshop_slash_Step_0_gml_154_0");
				msgnext(buythisstring);
				scr_readychoicer(opt1, opt2);

				with (obj_dw_fcastle_pinkshop)
					menupopup(3);

				d_make(1);
			}
		}

		if (myinteract == 4 && global.choice != -1) {
			if (global.choice == 0) {
				var ind = other.myindex;

				with (obj_dw_fcastle_pinkshop)
					trytobuy(ind);

				myinteract = 99;
			}

			if (global.choice == 1) {
				k_d();
				myinteract = 0;
				global.interact = 0;
			}
		}
	}
}

with (yellow) {
	with (podium) {
		if (other.bought)
			myinteract = -99;

		if (myinteract == 3) {
			global.interact = 1;

			if (other.marker.image_alpha > 0.8) {
				myinteract = 4;
				scr_speaker("yellow");
				msgsetsubloc(0, "~1* If it helps you do your~2justice.../", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_pinkshop_slash_Step_0_gml_190_0");
				scr_anyface_next("no_name", 0);
				msgnextloc("* \"YellowHat\" - Armor^1. Spells are 20`% stronger./", "obj_dw_fcastle_pinkshop_slash_Step_0_gml_192_0");
				msgnext(buythisstring);
				scr_readychoicer(opt1, opt2);

				with (obj_dw_fcastle_pinkshop)
					menupopup(3);

				d_make(1);
			}
		}

		if (myinteract == 4 && global.choice != -1) {
			if (global.choice == 0) {
				var ind = other.myindex;

				with (obj_dw_fcastle_pinkshop)
					trytobuy(ind);

				myinteract = 99;
			}

			if (global.choice == 1) {
				k_d();
				myinteract = 0;
				global.interact = 0;
			}
		}
	}
}

with (orange) {
	with (podium) {
		if (other.bought)
			myinteract = -99;

		if (myinteract == 3) {
			global.interact = 1;

			if (other.marker.image_alpha > 0.8) {
				myinteract = 4;
				scr_speaker("orange");
				msgsetsubloc(0, "~1* Obviously mine's the best!/", (global.lang == "ja") ? "\\m2\t\t\t" : "\\m2\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_pinkshop_slash_Step_0_gml_228_0");
				scr_anyface_next("no_name", 0);
				msgnextloc("* \"O.Glove\" - Armor^1. Susie's SCYTHEMARE will cost less TP./", "obj_dw_fcastle_pinkshop_slash_Step_0_gml_230_0");
				msgnext(buythisstring);
				scr_readychoicer(opt1, opt2);

				with (obj_dw_fcastle_pinkshop)
					menupopup(3);

				d_make(1);
			}
		}

		if (myinteract == 4 && global.choice != -1) {
			if (global.choice == 0) {
				var ind = other.myindex;

				with (obj_dw_fcastle_pinkshop)
					trytobuy(ind);

				myinteract = 99;
			}

			if (global.choice == 1) {
				k_d();
				myinteract = 0;
				global.interact = 0;
			}
		}
	}
}

with (green) {
	with (podium) {
		if (other.bought)
			myinteract = -99;

		if (myinteract == 3) {
			global.interact = 1;

			if (other.marker.image_alpha > 0.8) {
				myinteract = 3.2;
				timer = 0;
			}
		}

		if (myinteract == 3.2) {
			var gr = other.marker;
			timer++;

			if (timer == 1)
				sprite_set(gr, 7237, 0, 0);

			if (timer == 15) {
				sprite_set(gr, 7237, 1, 0);
				snd_play(snd_xylophone_blink);
			}

			if (timer == 30) {
				sprite_set(gr, 7454, 0, 0);
				timer = 0;
				myinteract = 3.5;
			}
		}

		if (myinteract == 3.5) {
			scr_speaker("no_name");
			msgsetloc(0, "* \"GreenApron\" - Armor^1. Slightly recover HP when defending./", "obj_dw_fcastle_pinkshop_slash_Step_0_gml_294_0");
			msgnext(buythisstring);
			scr_readychoicer(opt1, opt2);

			with (obj_dw_fcastle_pinkshop)
				menupopup(1);

			d_make(1);
			myinteract = 4;
		}

		if (myinteract == 4 && global.choice != -1) {
			didbuy = false;

			if (global.choice == 0) {
				var ind = other.myindex;

				with (obj_dw_fcastle_pinkshop)
					trytobuy(ind);

				myinteract = 99;
			}

			if (global.choice == 1) {
				k_d();
				myinteract = 0;
				global.interact = 0;
			}
		}
	}
}

with (flowery) {
	with (podium) {
		if (other.bought)
			myinteract = -99;

		if (myinteract == 3) {
			global.interact = 1;

			if (other.marker.image_alpha > 0.8) {
				myinteract = 4;
				scr_speaker("no_name");
				msgsetloc(0, "* \"FloweryScarf\" - Ralsei's ultimate weapon^1. Only costs 1F$./", "obj_dw_fcastle_pinkshop_slash_Step_0_gml_331_0");
				scr_anyface_next("flowery_noface", 0);
				msgnextloc("\\EO* Obviously you need it..^1. don't you^1, Raly?/", "obj_dw_fcastle_pinkshop_slash_Step_0_gml_333_0");
				scr_anyface_next("no_name", 0);
				msgnextloc("* Buy this for 1 Flowery Dollar?/", "obj_dw_fcastle_pinkshop_slash_Step_0_gml_335_0");
				scr_readychoicer(opt1, opt2);

				with (obj_dw_fcastle_pinkshop)
					menupopup(4, 1, 0);

				d_make(1);
			}
		}

		if (myinteract == 4 && global.choice != -1) {
			if (global.choice == 0) {
				var ind = other.myindex;

				with (obj_dw_fcastle_pinkshop)
					trytobuy(ind);

				myinteract = 99;
			}

			if (global.choice == 1) {
				k_d();
				myinteract = 0;
				global.interact = 0;
			}
		}
	}
}

if (con == 30) {
	var fd = global.flag[1411];
	var pc = global.flag[1312];
	var fcost = obj_dw_fcastle_pinkshop.flowercost;
	var pcost = obj_dw_fcastle_pinkshop.pinkcost;

	if (purchasecount == 3) {
		fcost = 1;
		pcost = 0;
	}

	k_d(3);

	if (fd < fcost || pc < pcost) {
		scr_speaker("no_name");
		msgsetloc(0, "* (You don't have enough.)/%", "obj_dw_fcastle_pinkshop_slash_Step_0_gml_381_0");
	} else {
		var str = scr_itemget_anytype_text(flower[tryingtobuy].itemindex, flower[tryingtobuy].itemtype);
		msgset(0, str);

		if (noroom == 0) {
			didbuy = true;
			global.flag[1411] -= fcost;
			global.flag[1312] -= pcost;
			flower[tryingtobuy].bought = true;
			updateFlags();
			snd_play(snd_pink_coin);
			snd_play(snd_equip);
		}
	}

	var _stay = 0;

	if (purchasecount == 4) {
		with (flower[6]) {
			with (podium) {
				markerstick = false;
				issolid = false;

				with (mysolid)
					instance_destroy();

				with (marker)
					scr_lerpvar("image_alpha", 2, 0, 40);
			}

			with (floorspotlight)
				scr_lerpvar("image_alpha", 1, 0, 40);
		}

		_stay = 3;
	}

	d_make(undefined, undefined, _stay);
	con = 40;
}

if (con == 40 && !d_ex()) {
	tryingtobuy = -1;

	for (var i = 0; i < 7; i++) {
		with (flower[i]) {
			with (podium)
				myinteract = 0;
		}
	}

	if (didbuy) {
		if (purchasecount == 3) {
			global.interact = 1;
			timer = 0;
			con = 45;
		} else if (purchasecount == 4) {
			global.interact = 1;
			scr_speaker("ralsei");
			msgsetloc(0, "\\ER* I'm..^1. I'm not wearing this stupid ribbon!/%", "obj_dw_fcastle_pinkshop_slash_Step_0_gml_439_0");
			d_make(undefined, undefined, undefined, 1);
			con = 99.5;
		} else {
			con = 20;
			global.interact = 0;
		}
	} else {
		con = 20;
		global.interact = 0;
	}
}

if (con == 99.5 && !d_ex()) {
	global.interact = 0;
	con = -40;
}

if (con == 45) {
	timer++;

	if (timer == 1) {
		hideFlPodiums(true);
		warpfade = scr_marker_ext(0, 0, spr_pxwhite, room_width, room_height, undefined, undefined, c_black, 900000);

		with (warpfade) {
			image_alpha = 0;
			scr_lerpvar("image_alpha", 0, 1, 15, 1, "in");
		}
	}

	if (timer == 32) {
		var loc = findspriteinfo(spr_krisu_dark, "CUT_1", undefined, undefined);

		with (obj_caterpillarchara) {
			offset = {
				x: x - obj_mainchara.x,
				y: y - obj_mainchara.y
			};
		}

		setxy(loc.x, loc.y, 1198);

		with (obj_caterpillarchara) {
			var memfacing = facing[0];
			x = loc.x + offset.x;
			y = loc.y + offset.y;
			scr_caterpillar_interpolate(name);
			facing[0] = memfacing;
		}

		var cam1 = findspriteinfo(spr_debug_cameraregionpreview, "CUT_1", undefined, undefined);
		var blueloc = findsprite(spr_blue_walk_back, "CUT_1", undefined, undefined);
		a_blue = scr_marker_fromasset(blueloc, undefined, 1);

		with (a_blue) {
			image_alpha = 0;
			image_index = 0;
			image_speed = 0;
		}
	}

	if (timer == 33) {
		obj_mainchara.cutscene = true;
		global.facing = 0;
		timer = 0;
		con = 50;
	}
}

if (con == 50) {
	con = 51;
	scr_cutscene_make();
	scr_maincharacters_actors();
	var kr1 = kr_actor;
	var su1 = su_actor;
	var ra1 = ra_actor;
	var cam1 = findspriteinfo(spr_debug_cameraregionpreview, "CUT_1", undefined, undefined);
	var blueloc = findsprite(spr_blue_walk_back, "CUT_1", undefined, undefined);
	var kr2 = findspriteinfo(spr_krisu_dark, "CUT_1", undefined, undefined);
	var su2 = findspriteinfo(spr_susie_walk_up_dw, "CUT_1", undefined, undefined);
	var ra2 = findspriteinfo(spr_ralsei_walk_up, "CUT_1", undefined, undefined);
	a_blue = scr_marker_fromasset(blueloc, undefined, 1);

	with (a_blue) {
		image_alpha = 0;
		image_index = 0;
		image_speed = 0;
	}

	with (su_actor) {
		usprite = spr_susie_walk_up_dw;
		rsprite = spr_susie_walk_right_dw_unhappy;
		dsprite = spr_susie_walk_down_dw_unhappy;
		lsprite = spr_susie_walk_left_dw_unhappy;
	}

	with (ra_actor) {
		usprite = spr_ralsei_walk_up;
		rsprite = spr_ralsei_walk_right_unhappy;
		dsprite = spr_ralsei_walk_down_unhappy;
		lsprite = spr_ralsei_walk_left_unhappy;
	}

	var suwait = scr_returnwait_instance(su1, su2, 6);
	var rawait = scr_returnwait_instance(ra1, ra2, 6);
	var krwait = scr_returnwait_instance(kr1, kr2, 6);
	var dawait = max(krwait, suwait, rawait);
	dawait = min(dawait, 30);
	c_sel(ra);
	c_walkto(ra2, dawait, "u");
	c_sel(su);
	c_walkto(su2, dawait, "u");
	c_sel(kr);
	c_facing("u");
	c_pannable(1);
	c_pan_fancy(cam1.x, cam1.y, dawait);
	c_wait(dawait);
	c_customfunc(function() {
		with (a_blue)
			scr_lerpvar("image_alpha", 0, 1, 15, 1, "in");
	});
	c_wait(15);
	c_wait(15);
	c_speaker("blue");
	c_msgsetsubloc(0, "~1* Did you choose wisely?/", (global.lang == "ja") ? "\\m5\t\t\t" : "\\m5\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_pinkshop_slash_Step_0_gml_571_0");
	c_msgnextsubloc("~1* It seems that there are~2no more pink shards./", (global.lang == "ja") ? "\\m5\t\t\t" : "\\m5\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_pinkshop_slash_Step_0_gml_572_0");
	c_msgnextsubloc("~1* Therefore^1, this is as far~2as we can help you in~2this dream.../", (global.lang == "ja") ? "\\m5\t\t\t" : "\\m5\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_pinkshop_slash_Step_0_gml_573_0");
	c_msgnextsubloc("~1* ..^1. unless someone else~2decides to come to your aid./%", (global.lang == "ja") ? "\\m5\t\t\t" : "\\m5\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_pinkshop_slash_Step_0_gml_574_0");
	c_msgfunc(function() {
		with (a_blue)
			scr_lerpvar("image_alpha", 1, 0, 30, 1, "in");
	});
	c_talk();
	c_wait_talk();
	c_wait_if(a_blue, "image_alpha", "<=", 0.01);
	c_var_instance(a_blue, "x", room_width * 4);
	var su3 = {
		x: kr2.x - 6,
		y: kr2.y + 32
	};
	var ra3 = {
		x: kr2.x - 2,
		y: kr2.y + 84
	};
	var suwait2 = scr_returnwait_instance(su2, su3, 4);
	var rawait2 = scr_returnwait_instance(ra2, ra3, 4);
	c_sel(su);
	c_walkto(su3, suwait2, "u");
	c_sel(ra);
	c_walkto(ra3, rawait2, "u");
	var dawait2 = max(suwait2, rawait2);
	c_panobj_fancy(kr_actor, dawait2);
	c_wait(dawait2);
	c_wait(1);
	c_pannable(0);
	c_actortoparty();
	c_terminatekillactors();
}

if (con == 51 && !instance_exists(obj_cutscene_master)) {
	global.flag[1846] = 4;
	con = 60;
	global.interact = 0;

	with (warpfade) {
		scr_lerpvar("image_alpha", 1, 0, 15, 2, "in");
		scr_doom(id, 15);
	}

	showflowerypodium(true);
	killgrass();
	global.flag[1846] = 5;
}

event_user(1);
