if (!init) {
	init = 1;

	if (global.flag[1372] == 1) {
		npc_worm.marker.sprite_index = spr_kooby_developed_eating;
		koobycon = 2;

		with (obj_waterable_trigger)
			instance_destroy();
	} else {
		with (obj_waterable_trigger) {
			if (extflag == "develop")
				on_water = other.develop_worm;
		}
	}
}

depth = npc_worm.depth - 1;

if (koobycon == 1) {
	koobytimer++;

	if (koobytimer == 1) {
		var fx = instance_create(npc_worm.x - 24, npc_worm.y - 24, obj_marker);
		fx.depth = npc_worm.marker.depth + 100;
		npc_worm.marker.sprite_index = spr_kooby_develop_animation_eating;
		npc_worm.marker.image_speed = 0.1;

		with (fx) {
			scr_darksize();
			sprite_index = spr_kooby_develop_effect;
			image_speed = 0.25;
			scr_doom(self, 80);
		}
	}

	npc_worm.marker.image_index = min(koobytimer / 10, 5);

	if (koobytimer == 30)
		snd_play(snd_sparkle_glock, 0.9, 1);

	if (koobytimer >= 80) {
		koobycon = 2;
		npc_worm.marker.sprite_index = spr_kooby_developed_eating;
		npc_worm.marker.image_speed = 0;
		global.interact = 0;
	}
}

if (koobycon == 2) {
	koobytimer++;

	if ((koobytimer % 6) == 0) {
		with (npc_worm.marker) {
			with (scr_afterimage_monochrome(65535, true)) {
				image_alpha = 0.4;
				scr_lerpvar("x", x, x - 10, 12);
				scr_lerpvar("y", y, y - 16, 12);
				scr_lerpvar("image_xscale", image_xscale, image_xscale + 0.6, 12);
				scr_lerpvar("image_yscale", image_yscale, image_yscale + 0.6, 12);
			}
		}
	}
}

with (npc_sign2) {
	if (myinteract == 3) {
		global.interact = 1;

		if (global.flag[1372] == 0) {
			scr_speaker("no_name");
			msgsetloc(0, "* (Specimen name: Kooby)/", "obj_dw_garden_fishingspot_slash_Step_0_gml_73_0");
			msgnextloc("* (Believes he looks the most like a Spring Dumpling out of any worm in the world.)/", "obj_dw_garden_fishingspot_slash_Step_0_gml_74_0");
			msgnextloc("* (Eats leaves and bread.)&* (Not much opportunity for development.)/%", "obj_dw_garden_fishingspot_slash_Step_0_gml_75_0");
		} else {
			scr_speaker("no_name");
			msgsetloc(0, "* (He developed.)/%", "obj_dw_garden_fishingspot_slash_Step_0_gml_80_0");
		}

		myinteract = 4;
		d_make();
		talked++;
	}

	if (myinteract > 3 && d_ex()) {
		var trig = 0;

		if (!i_ex(obj_writer))
			trig = 1;

		with (obj_writer) {
			if (halt)
				trig = 1;
		}

		if (!trig)
			marker.image_index += 0.25;
	}

	if (myinteract == 4 && !d_ex()) {
		myinteract = 0;
		marker.image_index = 0;
		global.interact = 0;
	}
}

var sel = self;

with (npc_worm) {
	with (obj_mainchara) {
		if (holding_item != -4 && global.flag[1372] == 0) {
			other.face1allowed = false;
			other.face3allowed = false;
		} else {
			other.face1allowed = true;
			other.face3allowed = true;
		}
	}

	if (myinteract == 3) {
		global.interact = 1;

		if (global.flag[1372] == 0) {
			scr_speaker("no_name");
			msgsetloc(0, "* Munf^1, munf^1. I look like a spring dumpling./%", "obj_dw_garden_fishingspot_slash_Step_0_gml_122_0");
		} else {
			scr_speaker("no_name");
			msgsetloc(0, "* I developed./%", "obj_dw_garden_fishingspot_slash_Step_0_gml_127_0");
		}

		myinteract = 4;
		d_make();
		talked++;
	}

	if (myinteract > 3 && d_ex()) {
		var trig = 0;

		if (!i_ex(obj_writer))
			trig = 1;

		with (obj_writer) {
			if (halt)
				trig = 1;
		}

		if (!trig)
			marker.image_index += 0.25;
	}

	if (myinteract == 4 && !d_ex()) {
		myinteract = 0;
		marker.image_index = 0;
		global.interact = 0;
	}
}

if (con == 0) {
	if (scr_trigcheck("charconremove")) {
		with (obj_darkcontroller)
			charcon = 0;
	}

	if (npc_sign.myinteract == 3) {
		with (obj_darkcontroller)
			charcon = 0;

		global.interact = 1;
		npc_sign.myinteract = 0;
		scr_speaker("no_name");
		msgsetloc(0, "* Fishing is for Pals Only./%", "obj_dw_garden_fishingspot_slash_Step_0_gml_197_0");
		d_make();
		viewcount++;
		con = 99;

		if (viewcount == 1)
			con = 10;

		if (viewcount == 2)
			con = 20;

		global.flag[1315] = 1;
	}
}

var camspeed = 12;

if (con == 10 && !d_ex()) {
	con = 11;
	var cam = findspriteinfo(spr_debug_cameraregionpreview, undefined, c_red);
	var startcamx = camerax();
	var startcamy = cameray();
	var camtime = scr_returnwait(startcamx, startcamy, cam.x, cam.y, camspeed);
	scr_cutscene_make();
	scr_maincharacters_actors();
	c_wait(1);
	c_sel(su);
	c_facing("r");
	c_sel(kr);
	c_facing("r");
	c_sel(ra);
	c_facing("r");
	c_pannable(1);
	c_wait(15);
	c_pan(cam.x, cam.y, camtime);
	c_wait(camtime + 1);
	c_wait(30);
	c_speaker("flowery");
	c_msgsetloc(0, "\\E0\\VK* You know^1, I love fishing^1. The activity of fishing./", "obj_dw_garden_fishingspot_slash_Step_0_gml_249_0");
	c_msgnextloc("\\E0\\VT* I could do it with you all day oldbuddy./", "obj_dw_garden_fishingspot_slash_Step_0_gml_250_0");
	c_facenext("asgore", "5");
	c_msgnextloc("\\E5* It sure is nice^1, isn't it^1? Lovely weather too./", "obj_dw_garden_fishingspot_slash_Step_0_gml_252_0");
	c_msgnextloc("\\E3* I bet Kris would love -/", "obj_dw_garden_fishingspot_slash_Step_0_gml_253_0");
	c_talk();
	c_wait_box(3);
	c_customfunc(function() {
		obj_fishingboat.as.sprite_index = spr_fishingboat_asgore_right;
	});
	c_wait_box_end(4);
	c_customfunc(function() {
		k_d();
	});
	c_wait_talk();
	c_customfunc(function() {
		global.writersnd[0] = snd_flowery_voiceclip_minipeppers;
	});
	c_customfunc(function() {
		obj_fishingboat.con = 1;
	});
	c_wait(15);
	c_speaker("flowery");
	c_msgsetloc(0, "\\E6\\Vz* Sweet mini peppers!^1! It's a jumbo!!!/%", "obj_dw_garden_fishingspot_slash_Step_0_gml_272_0");
	c_talk_wait();
	c_customfunc(function() {
		obj_fishingboat.con = 2;
	});
	c_wait_if(619, "con", "=", 2.3);
	c_wait(15);
	c_speaker("flowery");
	c_msgsetloc(0, "\\E0\\VI* Wow^1. If it isn't a whopping handmade pie^1. Your favorite./", "obj_dw_garden_fishingspot_slash_Step_0_gml_279_0");
	c_msgnextloc("\\E0\\VK* Mmmm^1, nice and moist^1. Fresh^1! From the pond./", "obj_dw_garden_fishingspot_slash_Step_0_gml_280_0");
	c_facenext("asgore", "X");
	c_msgnextloc("\\EX* Why^1, err^1, thank you^1! It's^1, err^1, lovely!/%", "obj_dw_garden_fishingspot_slash_Step_0_gml_282_0");
	c_talk_wait();
	c_pan(startcamx, startcamy, camtime);
	c_actortokris();
	c_actortocaterpillar();
	c_wait(camtime + 1);
	c_customfunc(function() {
		global.facing = 0;
	});
	c_pannable(0);
	c_terminatekillactors();
}

if (con == 20 && !d_ex()) {
	con = 22;

	with (obj_fishingboat)
		piewet = true;

	var cam = findspriteinfo(spr_debug_cameraregionpreview, undefined, c_red);
	var startcamx = camerax();
	var startcamy = cameray();
	var camtime = scr_returnwait(startcamx, startcamy, cam.x, cam.y, camspeed);
	scr_cutscene_make();
	scr_maincharacters_actors();
	c_wait(1);
	c_sel(su);
	c_facing("r");
	c_sel(kr);
	c_facing("r");
	c_sel(ra);
	c_facing("r");
	c_pannable(1);
	c_wait(15);
	c_pan(cam.x, cam.y, camtime);
	c_wait(camtime + 1);
	c_wait(30);
	c_speaker("flowery");
	c_msgsetloc(0, "\\E0\\VK* What's wrongpal^1? Ah^1, let me guess..^1. need some salt n pepper?/", "obj_dw_garden_fishingspot_slash_Step_0_gml_318_0");
	c_facenext("asgore", "4");
	c_msgnextloc("\\E4* Oh^1, that's all right^1! It's^1, er^1, just wonderful the way it is!/%", "obj_dw_garden_fishingspot_slash_Step_0_gml_320_0");
	c_talk_wait();
	c_pan(startcamx, startcamy, camtime);
	c_actortokris();
	c_actortocaterpillar();
	c_wait(camtime + 1);
	c_customfunc(function() {
		global.facing = 0;
	});
	c_pannable(0);
	c_terminatekillactors();
}

if (con == 11 || con == 22) {
	if (!instance_exists(obj_cutscene_master)) {
		global.facing = 0;

		with (obj_fishingboat)
			piewet = false;

		if (con == 22) {
			with (obj_fishingboat)
				instance_destroy();
		}

		con = 99;
	}
}

if (con == 99 && !d_ex()) {
	con = 0;
	global.interact = 0;
	npc_sign.myinteract = 0;
}

with (npc_worm) {
	with (marker)
		other.depth = depth;
}
