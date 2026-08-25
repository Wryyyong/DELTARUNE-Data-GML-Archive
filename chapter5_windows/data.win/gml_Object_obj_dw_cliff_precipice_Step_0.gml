var _p = id;
var doretreat = false;
scr_populatechars();

if (!init) {
	if (instance_exists(npc_umbrella))
		scr_addtosunshadows(npc_umbrella.marker);

	if (global.flag[1475] > 1) {
		with (obj_overworld_scarecrow)
			y += 20;
	} else if (global.flag[1475] == 1) {
		with (obj_overworld_scarecrow)
			instance_destroy();
	}

	battlecancel = function() {
		with (obj_overworld_scarecrow) {
			if (con != 0) {
				with (obj_talkbubble)
					instance_destroy();

				scaretimer = 0;
				scarecon = -1;
			}
		}
	};

	with (obj_climb_kris) {
		with (obj_mainchara)
			setxy(other.x, other.y);
	}

	if (!instance_exists(obj_overworld_scarecrow)) {
		fallcon = -1;
		scarecon = -1;
		setxy(room_width * 40, y, enemysign);
	}

	with (obj_overworld_scarecrow)
		scr_addtoselfshadows(false, id);

	init = 1;
}

if (scarecon == 0) {
	if (scr_trigcheck("scare1") && instance_exists(obj_overworld_scarecrow)) {
		scarecon = 1;
		scaretimer = 0;
	}
}

if (scarecon == 1) {
	scaretimer++;

	if (scaretimer == 1) {
		var _text = stringsetloc("I... shall#block your way.", "obj_dw_cliff_precipice_slash_Step_0_gml_65_0");

		if (global.plot >= 400)
			_text = stringsetloc("I missed you.", "obj_dw_cliff_precipice_slash_Step_0_gml_67_0");

		scarebub(_text, 150);
	}

	var langbuff = 0;

	if (global.lang == "jp")
		langbuff = 30;

	if (scaretimer == (80 + langbuff)) {
		var _text = stringsetloc("There's no#getting past me!", "obj_dw_cliff_precipice_slash_Step_0_gml_76_0");

		if (global.plot >= 400) {
			_text = stringsetloc("I missed you!", "obj_dw_cliff_precipice_slash_Step_0_gml_78_0");

			with (obj_overworld_scarecrow)
				makescarecrowspeed();
		}

		scarebub(_text, 99999);
	}

	battlecancel();
	doretreat = true;
}

if (scarecon == 4) {
	if (scr_trigcheck("scare1")) {
		with (obj_overworld_scarecrow)
			makescarecrowspeed();

		var _text = stringsetloc("Back#for more?", "obj_dw_cliff_precipice_slash_Step_0_gml_93_0");

		if (global.plot >= 400)
			_text = stringsetloc("You missed me!", "obj_dw_cliff_precipice_slash_Step_0_gml_95_0");

		scarebub(_text, 99999);
		scarecon = 5;
	}
}

if (scarecon == 5) {
	battlecancel();
	doretreat = true;
}

if (fallcon == 0) {
	if (scr_trigcheck_ext("fall1", 1166)) {
		fallcon = 0.1;
		scr_delay_var("fallcon", 1, 20);
	}
}

if (fallcon == 1) {
	with (obj_overworld_scarecrow)
		facing = 1;

	var _text = stringsetloc("Oh hoh~!", "obj_dw_cliff_precipice_slash_Step_0_gml_121_0");
	scarebub(_text, 999999);
	fallcon = 2;
}

if (fallcon == 2) {
	if (scr_trigcheck_ext("fall2", 1166)) {
		fallcon = 0.1;
		scr_delay_var("fallcon", 3, 20);

		with (obj_overworld_scarecrow)
			makescarecrowspeed();
	}
}

if (fallcon == 3) {
	var _text = stringsetloc("Hahaha, you have#to fight me now!", "obj_dw_cliff_precipice_slash_Step_0_gml_136_0");
	scarebub(_text, 999999);
	fallcon = 5;
}

if (fallcon == 4) {
	with (obj_climb_kris) {
		if (fallingcon == 1) {
			scr_debug_print("fall");
			other.fallcon = 5;
		}
	}
}

if (fallcon == 5) {
	if (scr_trigcheck_ext("fall3", 1166)) {
		with (obj_overworld_scarecrow)
			makeidle();

		fallcon = 6;
		var _text = stringsetloc("Haha, you fell#right where I#wanted you to!", "obj_dw_cliff_precipice_slash_Step_0_gml_157_0");
		scarebub(_text, 999999);
		falltimer = 0;
		scarecon = -1;
	}
}

if (fallcon == 6) {
	falltimer++;
	var langbuff = 0;

	if (global.lang == "ja")
		langbuff = 30;

	if (falltimer == 90) {
		with (obj_overworld_scarecrow)
			makescarecrowspeed();

		var _text = stringsetloc("There's no#escape now!!", "obj_dw_cliff_precipice_slash_Step_0_gml_171_0");
		scarebub(_text, 999999);
	}

	battlecancel();
	doretreat = true;

	if (scarecon != -1)
		fallcon = -1;
}

slidetimer++;

if (slidecon == 0 && slidetimer > 30) {
	if (global.plot > 350) {
		slidecon = -1;
	} else {
		var trig = 0;

		with (obj_mainchara) {
			if (sliding) {
				trig = 1;
				scr_speaker("susie");
				msgsetsubloc(0, "\\ED* Flowers that wanna be human...", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_dw_cliff_precipice_slash_Step_0_gml_198_0");
				d_make_plat(0, 5);
			}
		}

		if (trig == 1) {
			slidecon = 1;
			slidetimer = 0;
		}
	}
}

if (slidecon == 1 && slidetimer > 120) {
	with (obj_mainchara) {
		if (!sliding) {
			global.interact = 1;
			other.slidecon = 2;
			scr_speaker("susie");
			msgsetloc(0, "\\ET* ..^1. must feel weird^1, huh^1, Kris?/%", "obj_dw_cliff_precipice_slash_Step_0_gml_216_0");
			d_make();
		}
	}
}

if (slidecon == 2 && !d_ex()) {
	global.interact = 0;
	slidecon = 3;
}

if (doretreat == true) {
	if (scr_trigcheck("scareretreat")) {
		scaretimer = 0;
		var _text = stringsetloc("FIGHT ME,#COWARD!", "obj_dw_cliff_precipice_slash_Step_0_gml_234_0");

		with (obj_overworld_scarecrow)
			makescarecrowspeed();

		if (global.plot >= 400) {
			_text = stringsetloc("You didn't#miss me?", "obj_dw_cliff_precipice_slash_Step_0_gml_237_0");

			with (obj_overworld_scarecrow)
				makescarecrowsad();
		}

		scarebub(_text, 180);
		scarecon = 4;
	}
}

event_user(5);
