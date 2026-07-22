cx = camerax();
cy = cameray();

if (!init)
	init = 1;

if (con == 0) {
	if (!plot_check_on || global.plot < plot_post) {
		show_debug_message_concat("cutscene start");
		con = 1;
		alarm[0] = 1;
		global.interact = 1;
		scr_setparty(1, 1);
	} else {
		con = 999;
	}
}

if (con == 2) {
	con = 3;
	cutscene_master = scr_cutscene_make();
	customcon = 0;
	scr_maincharacters_actors();
	scr_losechar();

	if (i_ex(obj_caterpillarchara))
		instance_destroy(obj_caterpillarchara);

	c_pannable(1);
	c_pan(0, 0, 1);
	kr_actor.x = 336;
	kr_actor.y = obj_krmarker.y;
	kr_actor.visible = false;
	su_actor.x = 400;
	su_actor.y = obj_sumarker.y + 14;
	su_actor.visible = false;
	ra_actor.x = -64;
	ra_actor.y = obj_ramarker.y;
	ra_actor.sprite_index = spr_ralsei_running_right;
	ra_actor.auto_walk = false;
	ra_actor.auto_facing = false;
	ra_actor.image_speed = 0.4;
	su_actor.sprite_index = spr_susie_upright;
	su_actor.image_index = 2;
	su_actor.auto_facing = false;
	c_sel_facing(kr, "r");
	c_customfunc(function() {
		with (obj_border_controller)
			fade_out_overlay_layer(0, 0, 60);
	});
	c_var_lerp_instance(white, "image_alpha", 1, 0, 60, 2, "out");
	c_wait(50);
	var _runtime = 30;
	c_sel(ra);
	c_walkdirect(320, ra_actor.y, _runtime);
	c_wait(_runtime);
	c_sprite(spr_ralsei_runhalt);
	c_imagespeed(0);
	c_imageindex(0);
	c_speaker("ralsei");
	c_msgsetloc(0, "\\Eg* Flowery!/%", "obj_dw_flowery_tree_slash_Step_0_gml_89_0");
	c_talk_wait();
	c_sprite(spr_ralsei_running_right);
	c_imagespeed(0.4);
	c_walkdirect(704, ra_actor.y, _runtime);
	c_wait(_runtime + 1);
	c_setxy(obj_ramarker.x + 56, obj_ramarker.y - 6);
	c_customfunc(function() {
		ra_actor.image_xscale = -2;
	});
	c_sprite(spr_ralsei_spellready);
	c_imagespeed(0.25);
	c_wait(10);
	c_pan(460, 0, 90);
	c_wait(75);
	c_sel_sprite(ra, 2453);
	c_imageindex(0);
	c_wait_if(ra_actor, "image_index", ">=", 6);
	c_customfunc(function() {
		var _h = instance_create(marker_flowery.x, marker_flowery.y, obj_healanim);
		snd_play(snd_power);
		_h.target = marker_flowery;
	});
	c_wait_if(ra_actor, "image_index", ">=", 10);
	c_sprite(spr_ralsei_upleft);
	c_customfunc(function() {
		ra_actor.image_xscale = 2;
		ra_actor.x -= 56;
		ra_actor.y += 6;
		var _w = instance_create(marker_flowery.x, marker_flowery.y + 80, obj_dmgwriter);
		_w.specialmessage = 1;
	});
	c_image_speed(0);
	c_mus2("initloop", "flowery_sad.ogg", 0);
	c_wait(60);
	c_speaker("ralsei");
	c_msgsetloc(0, "\\Eg* Flowery..^1. Flowery^1, say something!/", "obj_dw_flowery_tree_slash_Step_0_gml_138_0");
	c_facenext("flowery_s", "Y");
	c_msgnextloc("\\EY* ..^1. Raly./", "obj_dw_flowery_tree_slash_Step_0_gml_140_0");
	c_msgcmd("var", marker_flowery, "sprite_index", 5363);
	c_msgcmd("var", marker_flowery, "image_index", 1);
	c_msgnextloc("\\EU* You know..^1. your magic can't heal this..^1. so..^1. why.../%", "obj_dw_flowery_tree_slash_Step_0_gml_143_0");
	c_talk();
	c_wait_box(3);
	c_customfunc(function() {
		ra_actor.image_xscale = -2;
		ra_actor.x += 56;
		ra_actor.y -= 6;
		ra_actor.image_speed = 0.25;
	});
	c_sprite(spr_ralsei_spellready);
	c_waittalk();
	c_sel_sprite(ra, 2453);
	c_imageindex(0);
	c_wait_if(ra_actor, "image_index", ">=", 6);
	c_customfunc(function() {
		var _h = instance_create(marker_flowery.x, marker_flowery.y, obj_healanim);
		snd_play(snd_power);
		_h.target = marker_flowery;
	});
	c_wait_if(ra_actor, "image_index", ">=", 10);
	c_sprite(spr_ralsei_upleft);
	c_customfunc(function() {
		ra_actor.image_xscale = 2;
		ra_actor.x -= 56;
		ra_actor.y += 6;
		var _w = instance_create(marker_flowery.x, marker_flowery.y + 80, obj_dmgwriter);
		_w.specialmessage = 1;
	});
	c_image_speed(0);
	c_wait(30);
	c_speaker("ralsei");
	c_msgsetloc(0, "\\ER* Because I.../", "obj_dw_flowery_tree_slash_Step_0_gml_183_0");
	c_msgnextloc("\\Ei* I have to try^1, you know!?/%", "obj_dw_flowery_tree_slash_Step_0_gml_184_0");
	c_talk_wait();
	c_var_instance(marker_flowery, "image_index", 0);
	c_sel_sprite(su, 3926);
	c_visible(true);
	c_autowalk(false);
	c_var_lerp_instance(su_actor, "image_index", 0, 9, 30);
	c_walkdirect(obj_sumarker.x, obj_sumarker.y + 14, 30);
	c_wait(10);
	c_sel(kr);
	c_visible(true);
	c_walkdirect(obj_krmarker.x, obj_krmarker.y, 60);
	c_wait(22);
	c_sel_sprite(su, 5302);
	c_autowalk(false);
	c_addxy(0, -14);
	c_autowalk(false);
	c_imageindex(2);
	c_imagespeed(0);
	c_speaker("susie");
	c_msgsetloc(0, "\\Ec* Flowery^1! Flowery^1, are you OK?/", "obj_dw_flowery_tree_slash_Step_0_gml_207_0");
	c_facenext("flowery_s", "U");
	c_msgnextloc("\\EU* I..^1. I'm fine^1, princess..^1. I just need..^1. a little water./", "obj_dw_flowery_tree_slash_Step_0_gml_209_0");
	c_msgcmd("var", marker_flowery, "image_index", 2);
	c_msgnextloc("\\EY* Damn it..^1. flowers really are useless^1, aren't they?/", "obj_dw_flowery_tree_slash_Step_0_gml_211_0");
	c_msgnextloc("\\EX* They sit around looking beautiful^1, then they wither away.../", "obj_dw_flowery_tree_slash_Step_0_gml_212_0");
	c_msgnextloc("\\EW* Now^1, our caretaker is gone^1, and we'll.../", "obj_dw_flowery_tree_slash_Step_0_gml_213_0");
	c_msgcmd("var", marker_flowery, "image_index", 0);
	c_facenext("susie", "c");
	c_msgnextloc("\\Ec* We'll..^1. we'll take care of you!/", "obj_dw_flowery_tree_slash_Step_0_gml_216_0");
	c_sel_spritenext(su, 315);
	c_msgnextloc("\\EU* Give you light..^1. and water..^1. and stuff!/", "obj_dw_flowery_tree_slash_Step_0_gml_218_0");
	c_msgnextloc("\\Ec* And then..^1. we'll go and get ASGORE back!/", "obj_dw_flowery_tree_slash_Step_0_gml_219_0");
	c_facenext("flowery_s", "U");
	c_msgnextloc("\\EU* Haha^1, Susie..^1. how sweet you are./", "obj_dw_flowery_tree_slash_Step_0_gml_221_0");
	c_msgcmd("var", marker_flowery, "image_index", 2);
	c_msgnextloc("\\EX* Everyone^1, listen carefully to me./", "obj_dw_flowery_tree_slash_Step_0_gml_223_0");
	c_sel_spritenext(su, 7209);
	c_msgcmd("var", marker_flowery, "image_index", 0);
	c_msgnextloc("\\EX* Us plants^1, are neither Darkners nor Lightners./", "obj_dw_flowery_tree_slash_Step_0_gml_226_0");
	c_msgnextloc("\\EX* We are living beings.../", "obj_dw_flowery_tree_slash_Step_0_gml_227_0");
	c_msgnextloc("\\EX* ..^1. that take on new consciousness in the dark./", "obj_dw_flowery_tree_slash_Step_0_gml_228_0");
	c_msgcmd("var", marker_flowery, "image_index", 1);
	c_msgnextloc("\\EX* We can feel things others can't understand.../", "obj_dw_flowery_tree_slash_Step_0_gml_230_0");
	c_msgnextloc("\\EY* Something horrible is stirring underneath the town./", "obj_dw_flowery_tree_slash_Step_0_gml_231_0");
	c_msgnextloc("\\EY* A darkness beyond your imagination./", "obj_dw_flowery_tree_slash_Step_0_gml_232_0");
	c_msgcmd("var", marker_flowery, "image_index", 0);
	c_msgnextloc("\\EX* Susie..^1. Kris.../", "obj_dw_flowery_tree_slash_Step_0_gml_234_0");
	c_msgnextloc("\\EX* The road ahead of you is draped in shadow^1, but.../", "obj_dw_flowery_tree_slash_Step_0_gml_235_0");
	c_msgcmd("var", marker_flowery, "image_index", 2);
	c_msgnextloc("\\EW* But I know you can do it^1, as long as you stay together./", "obj_dw_flowery_tree_slash_Step_0_gml_237_0");
	c_msgcmd("var", marker_flowery, "image_index", 1);
	c_msgnextloc("\\EU* You two..^1. have the inner light that can save this world./", "obj_dw_flowery_tree_slash_Step_0_gml_239_0");
	c_msgcmd("var", marker_flowery, "image_index", 0);
	c_msgnextloc("\\EV* I..^1. just wish I wasn't..^1. so useless..../", "obj_dw_flowery_tree_slash_Step_0_gml_241_0");
	c_msgcmd("var", marker_flowery, "image_index", 1);
	c_facenext("ralsei", "k");
	c_msgnextloc("\\Ek* .../", "obj_dw_flowery_tree_slash_Step_0_gml_244_0");
	c_msgnextloc("\\Ej* You aren't useless^1, Flowery./", "obj_dw_flowery_tree_slash_Step_0_gml_245_0");
	c_msgnextloc("\\Ea* Having something to take care of.../", "obj_dw_flowery_tree_slash_Step_0_gml_246_0");
	c_msgnextloc("\\EQ* ..^1. gave Asgore purpose too./", "obj_dw_flowery_tree_slash_Step_0_gml_247_0");
	c_msgnextloc("\\Ek* Just being a flower..^1. that's enough for him!/", "obj_dw_flowery_tree_slash_Step_0_gml_248_0");
	c_facenext("flowery_s", "U");
	c_msgnextloc("\\EU* ..^1. ah^1, Raly./", "obj_dw_flowery_tree_slash_Step_0_gml_250_0");
	c_msgcmd("var", marker_flowery, "image_index", 0);
	c_msgnextloc("\\EW* You're not half bad yourself^1, you know that?/", "obj_dw_flowery_tree_slash_Step_0_gml_252_0");
	c_msgnextloc("\\EU* Maybe in another life^1, we could have..^1. been friends.../%", "obj_dw_flowery_tree_slash_Step_0_gml_253_0");
	c_talk_wait();
	c_var_lerp_to_instance(marker_flowery, "fog_amt", 1, 15);
	c_wait(30);
	c_var_instance(marker_flowery, "sprite_index", spr_cutflower);
	c_snd_play(snd_sparkle_glock);
	c_customfunc(function() {
		var _dir = random(360);

		repeat (5) {
			_dir += 72;
			var _sparkle = instance_create_depth(marker_flowery.x + 26, marker_flowery.y + 60, marker_flowery.depth - 50, obj_sparkle_fake_particle);

			with (_sparkle) {
				direction = _dir;
				speed = 0.2 + random(0.5);
				image_speed = 0.075;
				image_xscale = 2;
				image_yscale = 2;
				gravity = -0.02;
				x += lengthdir_x(15, direction);
				y += lengthdir_y(15, direction);
			}
		}
	});
	c_var_instance(marker_flowery, "fog_amt", 0);
	c_wait(10);
	c_sel_sprite(su, 7714);
	c_wait(120);
	c_sel_sprite(ra, 581);
	c_walkdirect(obj_ramarker.x - 28, obj_ramarker.y, 20);
	c_imagespeed(0.125);
	c_wait(20);
	c_imagespeed(0);
	c_imageindex(0);
	c_wait(5);
	c_speaker("ralsei");
	c_msgsetloc(0, "\\Ea* You two..^1. go seal the Fountain^1, okay?/", "obj_dw_flowery_tree_slash_Step_0_gml_311_0");
	c_sel(su);
	c_spritenext(591, 0);
	c_msgnextloc("\\E8* I'll..^1. stay here./", "obj_dw_flowery_tree_slash_Step_0_gml_314_0");
	c_sel(ra);
	c_spritenext(7893, 1);
	c_facenext("susie", "R");
	c_msgnextloc("\\ER* .../", "obj_dw_flowery_tree_slash_Step_0_gml_318_0");
	c_sel(su);
	c_spritenext(3561, 0);
	c_msgnextloc("\\EV* ..^1. alright./%", "obj_dw_flowery_tree_slash_Step_0_gml_322_0");
	c_spritenext(591, 0);
	c_talk_wait();
	c_sel(su);
	c_sprite(spr_susie_walk_left_dw_unhappy);
	c_autowalk(true);
	c_autofacing(false);
	c_walkdirect(obj_krmarker.x - 60, obj_krmarker.y - 14, 30);
	c_wait(30);
	c_sprite(spr_susie_walk_right_dw_unhappy);
	c_wait(15);
	c_customfunc(function() {
		ralseinpcmarker = scr_dark_marker(ra_actor.x, ra_actor.y, ra_actor.sprite_index);
		ralseinpcmarker.image_index = ra_actor.image_index;
		scr_depth(ralseinpcmarker);
	});
	c_sel(kr);
	c_facing("d");
	c_pannable(0);
	c_actortokris();
	c_actortocaterpillar();
	c_terminatekillactors();
	show_debug_message_concat("cutscene script complete");
	scr_getchar("su");
	scr_makecaterpillar(su_actor.x, su_actor.y, 2, 0);

	with (obj_caterpillarchara)
		visible = 0;
}

if (con == 3 && !i_ex(obj_cutscene_master)) {
	show_debug_message_concat("cutscene ended");
	global.interact = 0;
	global.facing = 0;

	if (plot_check_on)
		global.plot = plot_post;

	con = 999;

	with (obj_caterpillarchara)
		scr_caterpillar_interpolate();

	scr_depth(marker_flowery, 35);
	npc_flower = instance_create(marker_flowery.x + 6, marker_flowery.bbox_bottom - 40, obj_custom_interactable_solid);
	npc_flower.image_yscale = 40;
	npc_flower.image_xscale = 40;

	flower_trigger = function() {
		myinteract = 3;
		global.interact = 1;
		global.typer = 6;
		global.fc = 0;
		global.msc = 0;
		scr_speaker("none");
		msgsetloc(0, "* (A flower^1, torn in half.)/%", "obj_dw_flowery_tree_slash_Step_0_gml_385_0");
		mydialoguer = instance_create(0, 0, obj_dialoguer);
	};

	npc_flower.trigger_event = method(npc_flower.id, flower_trigger);
	npc_ralsei = instance_create(ralseinpcmarker.x, ralseinpcmarker.bbox_bottom - 40, obj_custom_interactable_solid);
	npc_ralsei.image_yscale = 40;
	npc_ralsei.image_xscale = 40;
	npc_ralsei.talks = 0;

	ralsei_trigger = function() {
		myinteract = 3;
		global.interact = 1;

		if (scr_flag_get(1445) == 0) {
			scr_flag_set(1445, 1);
			scr_speaker("ralsei");
			msgsetloc(0, "\\E8* ..^1. he just had to go and be dramatic^1, didn't he./", "obj_dw_flowery_tree_slash_Step_0_gml_408_0");
			msgnextloc("\\Ea* Idiot.../%", "obj_dw_flowery_tree_slash_Step_0_gml_409_0");
		} else {
			scr_speaker("ralsei");
			msgsetloc(0, "\\Ea* Kris..^1. please go seal the Fountain./%", "obj_dw_flowery_tree_slash_Step_0_gml_414_0");
		}

		mydialoguer = instance_create(0, 0, obj_dialoguer);
	};

	npc_ralsei.trigger_event = method(npc_ralsei.id, ralsei_trigger);
}
