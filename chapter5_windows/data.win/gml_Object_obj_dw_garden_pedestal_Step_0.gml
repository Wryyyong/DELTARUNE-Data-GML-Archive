if (!init)
	init = 1;

if (con == 1) {
	con = 2;
	scr_cutscene_make();
	scr_maincharacters_actors();
	var sumarker = scr_heromarker("su", "pickup");
	var ramarker = scr_heromarker("ra", "pickup");
	var radist = point_distance(ra_actor.x, ra_actor.y, ramarker[0], ramarker[1]) / 8;
	var sudist = point_distance(su_actor.x, su_actor.y, sumarker[0], sumarker[1]) / 8;
	c_sel(su);
	c_walkdirect(sumarker[0], sumarker[1], sudist);
	c_sel(ra);
	c_walkdirect(ramarker[0], ramarker[1], radist);
	c_wait(max(radist, sudist) + 1);
	c_sel(su);
	c_facing("u");
	c_sel(kr);
	c_facing("u");
	c_sel(ra);
	c_facing("u");
	c_wait(15);
	c_speaker("ralsei");
	c_msgsetloc(0, "\\E0* This watering can looks somewhat important.../", "obj_dw_garden_pedestal_slash_Step_0_gml_28_0");
	c_msgnextloc("\\E2* Kris^1, perhaps if you held it in your hands^1, you could.../%", "obj_dw_garden_pedestal_slash_Step_0_gml_29_0");
	c_talk_wait();
	c_customfunc(function() {
		with (obj_wateringcan_pedestal)
			event_user(0);

		event_user(0);
		scr_shakescreen();
		snd_play(snd_locker);
		global.flag[1363] = 1;
	});
	c_sel(kr);
	c_facing("d");
	c_wait(30);
	c_speaker("ralsei");
	c_msgsetloc(0, "\\EK* Okay./%", "obj_dw_garden_pedestal_slash_Step_0_gml_42_0");
	c_talk_wait();
	c_actortokris();
	c_actortocaterpillar();
	c_customfunc(function() {
		global.facing = 0;
	});
	c_terminatekillactors();
}

if (con == 2 && !i_ex(obj_cutscene_master)) {
	con = 3;
	global.interact = 0;
}
