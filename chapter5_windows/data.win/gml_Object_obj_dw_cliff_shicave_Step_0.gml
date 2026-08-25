if (!init) {
	init = 1;

	if (global.flag[1479] > 0) {
		with (npc_shi.marker)
			instance_destroy();

		with (npc_shi)
			instance_destroy();

		with (npc_sign)
			image_index = 8;

		con = 7;
	}
}

with (obj_plat_player)
	dashing = false;

if (con == 2) {
	if (scr_trigcheck("enemyreveal")) {
		con = 2.1;
		timer = 0;
		global.interact = 1;
	}
}

if (con == 2.1) {
	timer++;

	if (timer == 1) {
		with (npc_sign)
			scr_shakeobj();

		snd_play(snd_wing);
	}

	if (timer == 10) {
		obj_mainchara.cutscene = 1;
		scr_pan_to_obj(npc_shi.marker, 20);
	}

	if (timer == 30) {
		with (npc_sign)
			scr_lerpvar("image_index", 0, 7, 28);

		snd_play(snd_grab);
	}

	if (timer == 68) {
		with (instance_create(npc_shi.marker.x - 20, npc_shi.marker.y - 20, obj_animation)) {
			sprite_index = spr_poof;
			image_xscale = 2;
			image_yscale = 2;
			image_speed = 0.5;
			depth = other.npc_shi.marker.depth - 1;
		}

		snd_stop(snd_wing);
		snd_play(snd_wing);

		if (obj_mainchara.x > npc_shi.marker.x)
			global.facing = 3;
		else
			global.facing = 1;

		with (obj_caterpillarchara) {
			var ang = 2;

			if (x > (other.npc_shi.marker.x + 60))
				ang = 3;

			if (x < (other.npc_shi.marker.x - 60))
				ang = 1;

			facing[target] = ang;
		}
	}

	if (timer == 72) {
		npc_shi.marker.sprite_index = spr_scarecrow_idle;
		draw_shi_aura = true;
	}

	if (timer == 98) {
		snd_play(snd_orchhit);

		with (instance_create(x, y, obj_fx_speedlines))
			scr_doom(self, 10);
	}

	if (timer == 120) {
		scr_speaker("no_name");
		msgsetloc(0, "* All right^1, I admit it!/", "obj_dw_cliff_shicave_slash_Step_0_gml_30_0");
		msgnextloc("*\\M1 I'm an enemy!!!\nBring it in^1, buddy!!/%", "obj_dw_cliff_shicave_slash_Step_0_gml_31_0");
		d_make();
		con = 2.2;
		timer = 0;
	}
}

if (con == 2.2 && !d_ex() && !d_plat_exists(0)) {
	timer++;

	if (timer == 1)
		scr_pan_to_obj(obj_mainchara, 20);

	if (timer == 21) {
		global.facing = 0;
		obj_mainchara.cutscene = 0;
		con = 3;
		global.interact = 0;

		with (npc_shi) {
			issolid = false;

			with (mysolid)
				instance_destroy();
		}
	}
}

if (con == 3) {
	if (scr_trigcheck("enemyupset")) {
		con = 3.1;
		timer = 0;
		global.interact = 1;
		npc_shi.marker.sprite_index = spr_scarecrow_sad;
		scr_speaker("no_name");
		msgsetloc(0, "* H..^1. ha^1. Just kidding.\nI just..^1.\nI was just kidding./", "obj_dw_cliff_shicave_slash_Step_0_gml_54_0");
		msgnextloc("* Obviously...\nYou don't really want me to be an enemy.../", "obj_dw_cliff_shicave_slash_Step_0_gml_55_0");
		msgnextloc("* Ha.../%", "obj_dw_cliff_shicave_slash_Step_0_gml_56_0");
		d_make(0);
	}
}

if (global.flag[20] == 1) {
	draw_shi_aura = true;
	global.flag[20] = 0;
}

if (con == 3.1 && !d_ex() && !d_plat_exists(0)) {
	con = 4;
	global.interact = 0;
}

if (con == 4 || con == 3) {
	with (npc_shi.marker) {
		if (place_meeting(x, y, obj_mainchara)) {
			if (other.con == 3)
				other.con = 5.1;
			else
				other.con = 5;

			global.interact = 1;
			other.timer = 0;
		}
	}
}

if (con == 5) {
	timer++;

	if (timer == 1) {
		k_d();
		snd_play(snd_tensionhorn);
		snd_play_delay(snd_tensionhorn, 9, undefined, 1.1);
	}

	if (timer == 30) {
		scr_speaker("no_name");
		msgsetloc(0, "* Oh yeah^1, that noise^1, that was just^1, a trumpet^1, I just like to play^1, occasionally./%", "obj_dw_cliff_shicave_slash_Step_0_gml_96_0");
		d_make();
	}

	if (timer >= 60 && !d_ex()) {
		npc_shi.marker.touchsprite = npc_shi.marker.sprite_index;
		npc_shi.marker.whichmonster = 0;
		npc_shi.marker.myencounter = 212;
		con = 6;
		global.interact = 0;
		global.tempflag[66] = 1;
		var newme = scr_plat_encounter(npc_shi.marker, 1479);

		with (npc_shi.marker)
			instance_destroy();

		with (npc_shi)
			instance_destroy();

		newme.silent = true;
		draw_shi_aura = false;
		scr_delay_var("con", 7, 30);
	}
}

if (con == 5.1) {
	timer++;

	if (timer == 1) {
		snd_play(snd_tensionhorn);
		snd_play_delay(snd_tensionhorn, 9, undefined, 1.1);
	}

	if (timer == 11) {
		npc_shi.marker.touchsprite = npc_shi.marker.sprite_index;
		npc_shi.marker.whichmonster = 0;
		npc_shi.marker.myencounter = 212;
		con = 6;
		global.interact = 0;
		var newme = scr_plat_encounter(npc_shi.marker, 1479);

		with (npc_shi.marker)
			instance_destroy();

		with (npc_shi)
			instance_destroy();

		newme.silent = true;
		draw_shi_aura = false;
		scr_delay_var("con", 7, 30);
	}
}

var dea = draw_shi_aura;
var co = con;
var dep = npc_sign.depth;

with (npc_shi) {
	other.depth = depth - 1;

	with (marker) {
		if (i_ex(obj_plat_player))
			depth = dep - 1;
		else
			scr_depth();
	}
}

if (!instance_exists(npc_shi) && con > 6) {
	npc_sign.image_index = 8;

	if (global.tempflag[66] == 1)
		global.tempflag[66] = 0;
}
