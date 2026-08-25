if (con == 0 && !i_ex(obj_plat_barrier) && global.flag[1454] < 10 && global.interact == 0 && scr_trigcheck_ext("cutscene", 910)) {
	with (obj_darkcontroller)
		charcon = 0;

	con = 1;
	global.interact = 1;
	scr_miniface_init_flowers();
}

if (con == 1) {
	flower_ruined = global.flag[1886] > 0;
	gallopsnd = snd_loop(snd_horse_gallop);
	snd_volume(gallopsnd, 0, 0);

	with (obj_plat_enm_yellow_miniboss)
		instance_destroy();

	snd_volume(global.currentsong[1], 0, 30);
	show_debug_message_concat("cutscene started");
	con = 1.5;
	camy = obj_plat_camera.y;
	scr_delay_var("con", 2, 1);

	with (obj_dialoguer_plat)
		instance_destroy();

	global.interact = 1;
	scr_get_plat_followers();
	cutscene_master = scr_cutscene_make();
	c_plat_prepare_followers();
	scr_maincharacters_actors();
	ye = scr_setup_plat_actor(npc_yellow, "yellow");
	c_mus2("volume", 0, 20);
	var cam = findspriteinfo(spr_debug_cameraregionpreview, undefined, c_red);
	var startcamx = camerax();
	var startcamy = cameray();
	var camtime = scr_returnwait(startcamx, startcamy, cam.x, cam.y, 8);
	c_pannable(true);
	c_pan(cam.x, (camy - 240) + 40, camtime);
	c_plat_moveto(kr_actor, "cut1kr");
	c_plat_moveto(su_actor, "cut1su");
	c_plat_moveto(ra_actor, "cut1ra");
	c_wait(5);
	c_plat_goal_reached(kr_actor);
	c_plat_goal_reached(su_actor);
	c_plat_goal_reached(ra_actor);
	c_wait(15);
	c_mus("free");
	c_speaker("ralsei");
	c_msgsetsubloc(0, "\\EJ* That key..^1. you think it goes to the Yellow Door?/", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_ch5_DWCL01_slash_Step_0_gml_54_0");
	c_facenext("susie", "2");
	c_msgnextsubloc("\\E2* Only one way to find out.../%", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_ch5_DWCL01_slash_Step_0_gml_56_0");
	c_talk_wait();
	c_customfunc(function() {
		snd_volume(gallopsnd, 1, 120);
		snd_pitch(gallopsnd, 0.8);
		snd_pitch_time(gallopsnd, 1, 120);
		dark_overlay = instance_create(camerax(), cameray(), obj_marker);

		with (dark_overlay) {
			image_alpha = 0;
			image_blend = c_black;
			depth = 50000;
			image_xscale = 640;
			image_yscale = 480;
			sprite_index = spr_pxwhite;
			scr_lerpvar("image_alpha", 0, 0.3, 120);
		}
	});
	c_plat_moveto(su_actor, "cut2su");
	c_wait(5);
	c_plat_goal_reached(su_actor);
	c_plat_animate(su_actor, 8060);
	c_wait(25);
	c_plat_animate(su_actor, 3802);
	c_speaker("susie");
	c_msgsetsubloc(0, "\\EF* ?/%", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_ch5_DWCL01_slash_Step_0_gml_84_0");
	c_talk_wait();
	c_plat_animate(npc_yellow, 7327);
	c_var_instance(npc_yellow, "visible", true);
	var yy = npc_yellow.y;
	c_var_instance(npc_yellow, "y", yy - 600);
	c_lerpvar_instance(npc_yellow, "y", y, yy, 12, 1, "in");
	c_var_instance(npc_yellow, "image_speed", 0);

	repeat (13) {
		c_customfunc(function() {
			with (npc_yellow) {
				with (scr_afterimage_monochrome(65535, true)) {
					sprite_index = other.sprite_draw;
					x -= (other.sprite_offset_x * other.image_xscale);
					y -= (other.sprite_offset_y * other.image_yscale);
					image_alpha = 0.6;
				}

				with (scr_afterimage_monochrome(65535, true)) {
					sprite_index = other.sprite_draw;
					x -= (other.sprite_offset_x * other.image_xscale);
					y -= ((other.sprite_offset_y * other.image_yscale) - 32);
					image_alpha = 0.6;
				}
			}
		});
		c_wait(1);
	}

	c_var_instance(npc_hat, "con", 1);
	c_plat_animate(npc_yellow, 3854);
	c_customfunc(function(arg0) {
		snd_play(snd_whack_absurdlyloud, 0.2, 0.8);

		with (dark_overlay)
			instance_destroy();

		snd_stop(gallopsnd);

		with (arg0) {
			var yy = y;

			with (obj_plat_camera)
				shakey = 12;

			y = yy;

			with (instance_create(bbox_right, bbox_bottom, obj_animation)) {
				sprite_index = spr_plat_impact_shatter;
				hspeed = 6;
				friction = 0.4;
				image_speed = 0.5;
				scr_darksize();
			}

			for (var i = 1; i < 5; i++) {
				var ai = instance_create_depth(x, y, 100000, obj_afterimage_screen);

				with (ai) {
					xscale = 1;
					yscale = 1;
					alpha = 0.3;
					xrate = 0.03 * i;
					yrate = 0.03 * i;
					faderate = 0.025;
				}
			}
		}

		with (su_actor) {
			air_decel = 1;
			hspeed = 6;
			vspeed = -6;
		}

		with (ra_actor) {
			air_decel = 1;
			hspeed = 6;
			vspeed = -5;
		}

		with (kr_actor)
			hspeed = 12;
	}, npc_yellow);
	c_plat_animate(su_actor, 1027);
	c_plat_animate(ra_actor, 7633);
	c_var_instance(ra_actor, "image_speed", 0);
	c_var_instance(ra_actor, "image_index", 0);
	c_plat_animate(kr_actor, 5479);
	c_wait(16);
	c_var_instance(ra_actor, "image_index", 1);
	c_sel(kr);
	c_sprite(spr_kris_plat_idle);
	c_imagespeed(0);
	c_waitcustom();
	c_wait(12);
	c_wait(30);
	c_speaker("yellow");
	c_msgsetsubloc(0, "~1* Not so fast^1, y'all./", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_ch5_DWCL01_slash_Step_0_gml_175_0");
	c_msgnextsubloc("~1* ..^1. this YELLOW KEY^1, ain't goin'~2to no HUMAN criminells./%", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_ch5_DWCL01_slash_Step_0_gml_176_0");
	c_talk_wait();
	c_var_instance(npc_yellow, "physics", 0);
	c_var_instance(npc_yellow, "wallcollision", 0);
	c_plat_animate(npc_yellow, 1608);
	c_sel(ye);
	c_addxy(-11, 0);
	c_imagespeed(0.25);
	c_wait(20);
	c_plat_animate(npc_yellow, 6664);
	c_imagespeed(0);
	c_addxy(-13, -2);
	c_wait(10);
	c_sel(su);
	c_sprite(spr_susie_surprised_step_back_strip2);
	c_imagespeed(0);
	c_imageindex(1);
	c_sel(ra);
	c_sprite(spr_ralsei_surprised_right);
	c_mus2("initloop", "meeting_flower_cowboy.ogg", 1);
	c_speaker("yellow");
	c_msgsetsubloc(0, "~1* The name's YELLOW./", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_ch5_DWCL01_slash_Step_0_gml_206_0");

	if (flower_ruined) {
		c_msgnextsubloc("~1* I saw y'all human's^1. You~2crushified BLUE'S SPECIAL FLOWERS./", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_ch5_DWCL01_slash_Step_0_gml_208_0");
		c_msgnextsubloc("~1* An anythin' that hurts ol' BLUE..^1.~2THAT's the ultimate crime./", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_ch5_DWCL01_slash_Step_0_gml_209_0");
	} else {
		c_msgnextsubloc("~1* I saw y'all human's^1. Y'all're~2gonna STEAL OUR FOUNTAIN./", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_ch5_DWCL01_slash_Step_0_gml_212_0");
		c_msgnextsubloc("~1* No Fountain^1, no cowboys^1. And that~2ain't Asgore's IDEAL WORLD./", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_ch5_DWCL01_slash_Step_0_gml_213_0");
		c_msgnextsubloc("~1* Anythin' that hurts ol' ASGORE..^1.~2that's the ultimate crime./", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_ch5_DWCL01_slash_Step_0_gml_214_0");
	}

	c_msgnextsubloc("~1* So listen up^1. You got one last~2excuse./%", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_ch5_DWCL01_slash_Step_0_gml_216_0");
	c_sel(ye);
	c_spritenext(6772);
	c_msgfunc(function() {
		npc_yellow.x += 13;
	});
	c_talk_wait();
	c_imagespeed(0.2);
	c_wait(5);
	c_customfunc(makeguns);
	c_wait(10);
	c_imagespeed(0);
	c_sel(ra);
	c_sprite(spr_ralsei_raise_arms);
	c_plat_turn(ra_actor, "r");
	c_sel(su);
	c_sprite(spr_susie_surprised_step_back_strip2);
	c_imagespeed(0.2);
	c_imageindex(0);
	c_wait(6);
	c_imagespeed(0);
	c_speaker("yellow");
	c_msgsetsubloc(0, "~1* 'fore JUSTICE has its way with~2you./%", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_ch5_DWCL01_slash_Step_0_gml_240_0");
	c_talk_wait();
	c_wait(10);
	c_sel(su);
	c_sprite(spr_susie_look_back_right);
	c_wait(30);
	c_plat_turn(su_actor, "r");
	c_sprite(spr_susie_suspicious_glance);
	c_wait(12);
	c_sprite(spr_susie_suspicious);
	c_wait(30);
	c_sprite(spr_susie_suspicious_glance);
	c_wait(8);
	c_speaker("susie");
	c_msgsetsubloc(0, "\\EG* Dude that wasn't us./%", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_ch5_DWCL01_slash_Step_0_gml_257_0");
	c_talk_wait();
	c_sel(ye);
	c_addxy(-10, 0);
	c_sprite(spr_yellow_shock_hatless);
	c_var_instance(id, "hattimer", 1);
	c_imagespeed(0);
	c_imageindex(0);
	c_mus("pause");
	c_speaker("yellow");
	c_msgsetsubloc(0, "~1* Huh?/%", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_ch5_DWCL01_slash_Step_0_gml_270_0");
	c_talk_wait();
	c_wait(20);
	c_var_instance(id, "hattimer", 0);
	c_mus("resume");
	c_addxy(10, 0);
	c_sprite(spr_yellow_scratchinghead);
	c_imagespeed(0.25);
	c_speaker("yellow");
	c_msgsetsubloc(0, "~1* Well^1, it certainly looked like~2y'all./", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_ch5_DWCL01_slash_Step_0_gml_283_0");
	c_facenext("susie", "P");
	c_msgnextsubloc("\\EP* Really^1? No way^1, it was^1, uh.../", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_ch5_DWCL01_slash_Step_0_gml_285_0");
	c_sel(su);
	c_spritenext(2573);
	c_facenext("ralsei", "K");
	c_msgnextsubloc("\\EK* It was just flowers that looked like us!/", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_ch5_DWCL01_slash_Step_0_gml_289_0");
	c_sel(ra);
	c_spritenext(7118);
	c_facenext("yellow", 0);
	c_msgnextsubloc("~1* Flowers!^1? But.../", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_ch5_DWCL01_slash_Step_0_gml_293_0");
	c_sel(ye);
	c_spritenext(8018);
	c_msgnextsubloc("~1* Y'all don't look a bit like~2flowers./", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_ch5_DWCL01_slash_Step_0_gml_296_0");
	c_facenext("susie", "7");
	c_msgnextsubloc("\\E7* Neither do you./", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_ch5_DWCL01_slash_Step_0_gml_298_0");
	c_sel(su);
	c_msgfunc(su_actor.turn, false);
	c_spritenext(520);
	c_facenext("yellow", 0);
	c_msgnextsubloc("~1* Well darn my socks^1! Ain't that so./%", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_ch5_DWCL01_slash_Step_0_gml_303_0");
	c_sel(ye);
	c_spritenext(8429);
	c_talk_wait();
	c_customfunc(destroy_guns);
	c_sprite(spr_yellow_walk_right);
	c_imageindex(0);
	c_imagespeed(0);
	c_sel(ra);
	c_sprite(spr_ralsei_smile_left);
	c_speaker("yellow");
	c_msgsetsubloc(0, "~1* Sorry for the trouble^1, y'all^1!~2Take along this key.../", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_ch5_DWCL01_slash_Step_0_gml_317_0");
	c_facenext("susie", "7");
	c_msgnextsubloc("\\E7* Cool./%", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_ch5_DWCL01_slash_Step_0_gml_319_0");
	c_sel(su);
	c_spritenext(576, 0, 0);
	c_talk_wait();
	c_plat_stop_animation(su_actor);
	c_plat_moveto(su_actor, "cut2su", 20);
	c_wait(5);
	c_plat_goal_reached(su_actor);
	c_sprite(spr_susie_hold_lookdown_right);
	c_addxy(-4, 0);
	c_imageindex(0);
	c_wait(6);
	c_imageindex(1);
	c_snd_play(snd_item);
	c_var_instance(npc_key, "visible", false);
	c_var_instance(npc_glow, "visible", false);
	c_wait(10);
	c_plat_stop_animation(su_actor);
	c_addxy(5, 0);
	c_wait(30);
	c_plat_moveto(su_actor, "cut2su", 80);
	c_wait(5);
	c_plat_goal_reached(su_actor);
	c_sprite(spr_susied_dark_stealth_unhappy);
	c_imagespeed(0);
	c_imageindex(0);
	c_sel(ra);
	c_sprite(spr_ralsei_left);
	c_mus("pause");
	c_sel(ra);
	c_sprite(spr_ralsei_surprised_left);
	c_sel(ye);
	c_sprite(spr_yellow_hat_downright);
	c_speaker("yellow");
	c_msgsetsubloc(0, "~1* Wait a durn second./%", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_ch5_DWCL01_slash_Step_0_gml_361_0");
	c_talk_wait();

	if (flower_ruined) {
		c_speaker("yellow");
		c_msgsetsubloc(0, "~1* If you ain't crushin'~2BLUE's flowers.../%", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_ch5_DWCL01_slash_Step_0_gml_367_0");
		c_talk_wait();
	} else {
		c_speaker("yellow");
		c_msgsetsubloc(0, "~1* If you ain't stealin'~2the Fountain?/%", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_ch5_DWCL01_slash_Step_0_gml_371_0");
		c_talk_wait();
	}

	c_customfunc(makeguns);
	c_sprite(spr_yellow_cool_point);
	c_sel(ra);
	c_sprite(spr_ralsei_raise_arms);
	c_plat_turn(ra_actor, "r");
	c_sel(su);
	c_sprite(spr_susied_dark_stealth_spotted);
	c_speaker("yellow");
	c_msgsetsubloc(0, "~1* Mind explainin' who DID?/%", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_ch5_DWCL01_slash_Step_0_gml_387_0");
	c_talk_wait();
	c_wait(30);
	c_sprite(spr_susie_suspicious_glance);
	c_wait(40);
	c_sprite(spr_susie_suspicious);
	c_speaker("susie");
	c_msgsetsubloc(0, "\\EG* Uhhh.../", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_ch5_DWCL01_slash_Step_0_gml_397_0");
	c_msgnextsubloc("\\EF* You?/%", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_ch5_DWCL01_slash_Step_0_gml_398_0");
	c_spritenext(2573);
	c_talk_wait();
	c_customfunc(destroy_guns);
	c_sel(ra);
	c_sprite(spr_ralsei_left);
	c_sel(ye);
	c_sprite(spr_yellow_shock_hatless);
	c_var_instance(id, "hattimer", 1);
	c_imagespeed(0);
	c_imageindex(0);
	c_speaker("yellow");
	c_msgsetsubloc(0, "~1* M..^1. ME!?/", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_ch5_DWCL01_slash_Step_0_gml_416_0");
	c_facenext("susie", "7");
	c_msgnextsubloc("\\E7* I mean..^1. you don't even look like a flower^1, right?/", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_ch5_DWCL01_slash_Step_0_gml_418_0");
	c_sel(su);
	c_msgnextsubloc("\\EP* Human criminal..^1. kinda sounds like you?/%", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_ch5_DWCL01_slash_Step_0_gml_420_0");
	c_msgfunc(su_actor.turn, false);
	c_spritenext(507);
	c_talk_wait();
	c_var_instance(id, "supershock", 1);
	c_var_instance(id, "hattimer", 1);
	c_imagespeed(0);
	c_imageindex(0);
	c_wait(ceil(50.26548245743669));
	c_snd_play(snd_damage);
	c_sel(ye);
	c_shakeobj();
	c_sprite(spr_yellow_sad_walk_right);
	c_addxy(0, 4);
	c_imagespeed(0);
	c_imageindex(0);
	c_mus("resume");
	c_mus2("pitch", 0.5, 30);
	c_speaker("yellow");
	c_msgsetsubloc(0, "~1* Oh..^1. that's right^1, ain't it.../", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_ch5_DWCL01_slash_Step_0_gml_444_0");

	if (flower_ruined) {
		c_msgnextsubloc("~1* I was THERE^1, wasn't I^1? At the seen~2of the crime.../", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_ch5_DWCL01_slash_Step_0_gml_448_0");
		c_msgnextsubloc("~1* Oh^1, Blue^1, forgive me..^1. I was~2the criminell all along.../", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_ch5_DWCL01_slash_Step_0_gml_449_0");
	} else {
		c_msgnextsubloc("~1* I KNEW^1, didn't I^1? About stealin'~2the Fountain.../", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_ch5_DWCL01_slash_Step_0_gml_451_0");
		c_msgnextsubloc("~1* Oh^1, Asgore^1, forgive me..^1. I was~2the criminell all along.../", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_ch5_DWCL01_slash_Step_0_gml_452_0");
	}

	c_msgnextsubloc("~1* And for that I deserve..^1. a~2criminell's JUSTICE./%", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_ch5_DWCL01_slash_Step_0_gml_455_0");
	c_sel(ra);
	c_spritenext(4130);
	c_sel(su);
	c_spritenext(2573);
	c_talk_wait();
	c_plat_moveto(npc_yellow, "cut3ye");
	c_sel(ye);
	c_imagespeed(0.1);
	c_var_instance(npc_yellow, "hspeed_max", 5);
	c_wait(35);
	c_plat_turn(su_actor, "r");
	c_wait(45);
	c_plat_turn(kr_actor, "r");
	c_plat_goal_reached(npc_yellow);
	c_imagespeed(0);
	c_imageindex(0);
	c_sel(su);
	c_sprite(spr_susie_surprised_step_back_strip2);
	c_imagespeed(0);
	c_imageindex(1);
	c_sel(ye);
	c_plat_turn(npc_yellow, "l");
	c_speaker("susie");
	c_msgsetsubloc(0, "\\E6* Uhh^1, hey^1. Look^1. I mean^1, you..^1. you didn't know^1, man./%", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_ch5_DWCL01_slash_Step_0_gml_485_0");
	c_talk_wait();
	c_wait(30);
	c_sel(su);
	c_sprite(spr_susie_right_dw);
	c_sel(ra);
	c_sprite(spr_ralsei_left);
	c_mus2("pitch", 1.5, 15);
	c_sel(ye);
	c_sprite(spr_yellow_scratchinghead);
	c_imagespeed(0.5);
	c_speaker("yellow");
	c_msgsetsubloc(0, "~1* Wait a sec^1, you're right!/%", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_ch5_DWCL01_slash_Step_0_gml_502_0");
	c_talk_wait();
	c_wait(15);
	c_mus2("pitch", 0.5, 15);
	c_sel(su);
	c_sprite(spr_susie_surprised_step_back_strip2);
	c_imagespeed(0);
	c_imageindex(1);
	c_sel(ra);
	c_sprite(spr_ralsei_shocked_left);
	c_sel(ye);
	c_sprite(spr_yellow_depressed);
	c_imagespeed(0);
	c_imageindex(1);
	c_addxy(0, 16);
	c_speaker("yellow");
	c_msgsetsubloc(0, "~1* I was SO tricky^1, SO evil^1, I even~2trickified myself.../", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_ch5_DWCL01_slash_Step_0_gml_522_0");
	c_msgnextsubloc("~1* Into thinkin' I was ever a~2JUSTICE./", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_ch5_DWCL01_slash_Step_0_gml_523_0");
	c_spritenext(5841, 2, 0);
	c_sel(ra);
	c_spritenext(2959);
	c_sel(ye);
	c_msgnextsubloc("~1* Oh^1, IT'S WORSE^1! I gotta be~2punished eternal-style now.../%", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_ch5_DWCL01_slash_Step_0_gml_528_0");
	c_spritenext(5841, 3, 0);
	c_talk_wait();
	c_var_instance(npc_yellow, "key_right_override", 1);
	c_wait(20);
	c_plat_turn(ra_actor, "r");
	c_sel(ra);
	c_sprite(spr_ralsei_walk_right_headdown);
	c_imagespeed(0);
	c_imageindex(0);
	c_wait(30);
	c_sel(su);
	c_sprite(spr_susie_suspicious);
	c_speaker("susie");
	c_msgsetsubloc(0, "\\EG* Well..^1. key^1, got./", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_ch5_DWCL01_slash_Step_0_gml_545_0");
	c_facenext("ralsei", "U");
	c_msgnextsubloc("\\EU* .../", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_ch5_DWCL01_slash_Step_0_gml_547_0");
	c_msgfunc(ra_actor.turn, 0);
	c_facenext("susie", "E");
	c_msgnextsubloc("\\EE* We should check on that guy./", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_ch5_DWCL01_slash_Step_0_gml_550_0");
	c_msgfunc(su_actor.turn, 0);
	c_facenext("ralsei", "M");
	c_msgnextsubloc("\\EM* ..^1. yeah.../%", (global.lang == "ja") ? stringset("&\t\t\t") : stringset("&"), "obj_ch5_DWCL01_slash_Step_0_gml_553_0");
	c_talk_wait();
	c_plat_stop_animation(ra_actor);
	c_plat_stop_animation(su_actor);
	c_panobj(kr_actor, camtime);
	c_customfunc(function(arg0) {
		with (obj_panner) {
			panx += 14;
			finalx += 14;
			pany = 0;
			finaly = arg0 - 240;
		}
	}, camy);
	c_mus2("volume", 0, camtime);
	c_wait(camtime + 5);
	c_mus("free");
	c_mus2("initloop", "flower_castle.ogg");
	c_mus2("volume", 1, 1);
	c_pannable(false);
	c_actortokris();
	c_actortocaterpillar();
	c_terminatekillactors();
}

if (con == 2 && !i_ex(obj_cutscene_master)) {
	if (!instance_exists(obj_cutscene_master)) {
		scr_keyitemget(29);
		con = 3;
		global.interact = 0;
		global.flag[1454] = 10;

		with (obj_dw_fcastle_yellow_miniboss)
			make_bounceflowers();
	}
}

if (hattimer > 0) {
	hattimer++;

	if (hattimer == 2) {
		with (npc_yellow)
			scr_shakeobj();

		snd_stop(snd_grab);
		snd_play(snd_grab);
	}
}

if (i_ex(npc_yellow))
	depth = npc_yellow.depth - 1;
