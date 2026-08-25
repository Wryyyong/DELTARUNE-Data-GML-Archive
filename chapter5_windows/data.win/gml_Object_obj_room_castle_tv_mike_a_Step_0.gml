if (con < 0)
	exit;

if (con == 0) {
	con = 1;
	alarm[0] = 30;
	global.interact = 1;
	global.facing = 0;
}

if (con == 2 && !d_ex()) {
	con = 11;
	cutscene_master = scr_cutscene_make();
	actor_count = 0;
	kr = 0;
	kr_actor = instance_create(obj_mainchara.x, obj_mainchara.y, obj_actor);
	scr_actor_setup(kr, kr_actor, "kris");
	kr_actor.sprite_index = obj_mainchara.sprite_index;
	kr_actor.depth = obj_mainchara.depth;

	with (obj_mainchara)
		visible = 0;

	c_sel(kr);
	c_visible(0);
	c_var_lerp_instance(blackall, "image_alpha", 1, 0, 60);
	c_wait(90);
	c_waitcustom();
}

if (con == 11 && !d_ex() && customcon == 1) {
	con = (sip_counter == 3) ? 13 : 11;
	customcon = 0;
	sip_counter++;
	c_waitcustom_end();

	if (sip_counter <= 3) {
		c_var_instance(pippins_marker, "image_index", 0);
		c_wait(15);
		sip();
	} else {
		sip_counter = 0;
	}

	c_waitcustom();
}

if (con == 13 && !d_ex() && customcon == 1) {
	con = 15;
	customcon = 0;
	c_waitcustom_end();
	c_var_instance(pippins_marker, "image_index", 0);
	c_wait(15);
	c_var_instance(id, "npc_animate", true);
	c_var_instance(id, "npc_animate_target", zapper_marker);
	c_msgside("top");
	c_speaker("no_name");
	c_msgsetloc(0, "* Hey boss^1, someone^1, uh..^1. just knocked./", "obj_room_castle_tv_mike_a_slash_Step_0_gml_87_0");
	c_msgnextloc("* Ya think that's^1, uh^1, Tenna?/%", "obj_room_castle_tv_mike_a_slash_Step_0_gml_88_0");
	c_talk_wait();
	c_var_instance(id, "npc_animate", false);
	c_var_instance(pippins_marker, "sprite_index", spr_pippins_expressions);
	c_speaker("no_name");
	c_msgsetloc(0, "* No way it's^1, Tenna^1, rubberbrain!/", "obj_room_castle_tv_mike_a_slash_Step_0_gml_98_0");
	c_msgnextloc("* If it was him^1, that knock'd be..^1. more glooby!/%", "obj_room_castle_tv_mike_a_slash_Step_0_gml_99_0");
	c_talk_wait();
	c_var_instance(pippins_marker, "sprite_index", spr_pippins_drink);
	c_waitcustom();
}

if (con == 15 && !d_ex() && customcon == 1) {
	con = (sip_counter == 3) ? 16 : 15;
	customcon = 0;
	sip_counter++;
	c_waitcustom_end();

	if (sip_counter <= 3) {
		c_var_instance(pippins_marker, "image_index", 0);
		c_wait(4);
		sip();
	} else {
		sip_counter = 0;
	}

	c_waitcustom();
}

if (con == 16 && !d_ex() && customcon == 1) {
	con = 17;
	customcon = 0;
	c_waitcustom_end();
	c_wait(30);
	c_var_instance(pippins_marker, "sprite_index", spr_pippins_drink_ow);
	c_var_instance(pippins_marker, "image_index", 0);
	c_wait(15);
	c_speaker("no_name");
	c_msgsetloc(0, "* By the way^1, what the heck is this drink you got me!?/%", "obj_room_castle_tv_mike_a_slash_Step_0_gml_149_0");
	c_talk_wait();
	c_wait(30);
	c_var_instance(id, "npc_animate", true);
	c_var_instance(pippins_marker, "sprite_index", spr_pippins_expressions);
	c_var_instance(pippins_marker, "image_index", 2);
	c_speaker("no_name");
	c_msgsetloc(0, "* Uhh^1, battery acid?/%", "obj_room_castle_tv_mike_a_slash_Step_0_gml_160_0");
	c_talk_wait();
	c_var_instance(id, "npc_animate", false);
	c_wait(15);
	c_var_instance(pippins_marker, "image_index", 1);
	c_speaker("no_name");
	c_msgsetloc(0, "* Battery - WHAT!?/", "obj_room_castle_tv_mike_a_slash_Step_0_gml_171_0");
	c_msgnextloc("* What the heck'd make you think I drink THAT!?/%", "obj_room_castle_tv_mike_a_slash_Step_0_gml_172_0");
	c_talk_wait();
	c_wait(15);
	c_var_instance(id, "npc_animate", true);
	c_var_instance(pippins_marker, "image_index", 0);
	c_speaker("no_name");
	c_msgsetloc(0, "* Well^1, it's my theory^1, boss./", "obj_room_castle_tv_mike_a_slash_Step_0_gml_182_0");
	c_msgnextloc("* Yous is green^1, so you'd look good with a green drink./%", "obj_room_castle_tv_mike_a_slash_Step_0_gml_183_0");
	c_talk_wait();
	c_var_instance(id, "npc_animate", false);
	c_wait(15);
	c_var_instance(pippins_marker, "sprite_index", spr_pippins_drink_wave);
	c_var_instance(pippins_marker, "image_index", 0);
	c_var_instance(pippins_marker, "image_speed", 0.4);
	c_speaker("no_name");
	c_msgsetloc(0, "* THEORY!^1? That's not a theory^1, that's just.../", "obj_room_castle_tv_mike_a_slash_Step_0_gml_197_0");
	c_msgnextloc("* You think just because something LOOKS cool.../", "obj_room_castle_tv_mike_a_slash_Step_0_gml_198_0");
	c_msgnextloc("* THAT makes it correct!?/%", "obj_room_castle_tv_mike_a_slash_Step_0_gml_199_0");
	c_talk_wait();
	c_wait(30);
	c_var_instance(id, "npc_animate", true);
	c_var_instance(pippins_marker, "image_index", 0);
	c_var_instance(pippins_marker, "image_speed", 0);
	c_speaker("no_name");
	c_msgsetloc(0, "* Uhh^1, yeah./%", "obj_room_castle_tv_mike_a_slash_Step_0_gml_210_0");
	c_talk_wait();
	c_wait(30);
	c_var_instance(id, "npc_animate", false);
	c_speaker("no_name");
	c_msgsetloc(0, "* .../%", "obj_room_castle_tv_mike_a_slash_Step_0_gml_218_0");
	c_talk_wait();
	c_var_instance(pippins_marker, "sprite_index", spr_pippins_expressions);
	c_var_instance(pippins_marker, "image_index", 3);
	c_wait(15);
	c_speaker("no_name");
	c_msgsetloc(0, "* .../%", "obj_room_castle_tv_mike_a_slash_Step_0_gml_228_0");
	c_talk_wait();
	c_var_instance(pippins_marker, "image_index", 0);
	c_wait(15);
	c_speaker("no_name");
	c_msgsetloc(0, "* Whatever./%", "obj_room_castle_tv_mike_a_slash_Step_0_gml_237_0");
	c_talk_wait();
	c_var_instance(pippins_marker, "sprite_index", spr_pippins_drink);
	c_waitcustom();
}

if (con == 17 && !d_ex() && customcon == 1) {
	con = (sip_counter == 3) ? 90 : 17;
	customcon = 0;
	sip_counter++;
	c_waitcustom_end();

	if (sip_counter <= 3) {
		c_var_instance(pippins_marker, "image_index", 0);
		c_wait(4);
		sip();
	} else {
		sip_counter = 0;
		c_mus2("volume", 0, 60);
		c_var_lerp_instance(blackall, "image_alpha", 0, 1, 60);
		c_wait(90);
		c_customfunc(function() {
			instance_create(0, 0, obj_persistentfadein);
			global.interact = 3;
			global.entrance = 3;
			snd_free_all();
			room_goto(room_dw_castle_tv);
		});
		c_wait(900000000);
	}

	c_waitcustom();
}

if (con == 90 && !d_ex() && customcon == 1) {
	con = 100;
	customcon = 0;
	global.facing = 0;
	c_waitcustom_end();
	c_sel(kr);
	c_facing("d");
	c_actortokris();
	c_actortocaterpillar();
	c_terminatekillactors();
}

if (con == 100 && !d_ex() && !i_ex(obj_cutscene_master)) {
	con = -1;
	global.interact = 0;
	snd_free_all();
}

if (npc_animate) {
	if (i_ex(obj_writer)) {
		if (global.typer == 6) {
			if (obj_writer.halt >= 1) {
				with (npc_animate_target) {
					image_speed = 0;
					image_index = 0;
				}
			} else {
				with (npc_animate_target)
					image_speed = 0.2;
			}
		} else {
			with (npc_animate_target) {
				image_speed = 0;
				image_index = 0;
			}
		}
	}
}
