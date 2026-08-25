if (!fixourpositions) {
	if (global.plot >= 399) {
		var loc = findspriteinfo(spr_debug_krmarker, "CUTSCENE_ASSETS", c_lime, undefined);

		if (point_distance(loc.x, loc.y, obj_mainchara.x, obj_mainchara.y) < 10) {
			global.facing = 0;
			scr_debug_print("FIX SPOT PLEASE");

			with (obj_caterpillarchara) {
				if (name == "susie")
					setxy(loc.x - 6, loc.y - 16);
				else
					setxy(loc.x - 2, loc.y - 12);

				for (var i = 0; i < 75; i += 1) {
					remx[i] = parent.x;
					remy[i] = parent.y;
					facing[i] = global.facing;
				}
			}
		}
	}

	fixourpositions = 1;
}

if (!init) {
	init = 1;
	kr_pos1 = findspriteinfo(spr_debug_krmarker, "CUTSCENE_ASSETS", c_white);
	su_pos1 = findspriteinfo(spr_debug_sumarker, "CUTSCENE_ASSETS", c_white);
	ra_pos1 = findspriteinfo(spr_debug_ramarker, "CUTSCENE_ASSETS", c_white);
	kr_pos2 = findspriteinfo(spr_debug_krmarker, "CUTSCENE_ASSETS", c_red);
	su_pos2 = findspriteinfo(spr_debug_sumarker, "CUTSCENE_ASSETS", c_red);
	ra_pos2 = findspriteinfo(spr_debug_ramarker, "CUTSCENE_ASSETS", c_red);
	ra_pos3 = findspriteinfo(spr_ralsei_butler_walk_up, "CUTSCENE_ASSETS", c_white);

	if (con == 0) {
		ra_marker = scr_dark_marker(ra_pos3.x, ra_pos3.y, spr_ralsei_butler_walk_up);

		with (obj_castlereflect_manager)
			add_reflection(other.ra_marker);
	}

	with (obj_custom_interactable_solid) {
		if (image_blend == c_red) {
			trigger_event = method(id, function() {
				if (scr_flag_get(1824) == 0) {
					scr_speaker("susie");
					msgsetloc(0, "\\EK* Hey man^1, didn't you^1, uhh^1, like^1? Being a butler and stuff?/", "obj_dw_fcastle_post_party_jail_slash_Step_0_gml_28_0");
					scr_anyface_next("ralsei", "n");
					msgnextloc("\\En* I'm finding^1, it's rather context based./%", "obj_dw_fcastle_post_party_jail_slash_Step_0_gml_30_0");
					myinteract = 3;
					global.interact = 1;
					mydialoguer = instance_create(0, 0, obj_dialoguer);
				}

				if (scr_flag_get(1824) == 1) {
					global.interact = 1;
					cutscenecon = 1;
					cutscene_master = scr_cutscene_make();
					c_speaker("no_name");
					c_msgsetloc(0, "* (The work season is over.)/", "obj_dw_fcastle_post_party_jail_slash_Step_0_gml_42_0");
					c_msgnextloc("* (Migration season begins.)/%", "obj_dw_fcastle_post_party_jail_slash_Step_0_gml_43_0");
					c_talk_wait();
					c_var_lerp_to_instance(obj_dw_fcastle_post_party_jail.outfit_marker, "y", 174, 50);
					c_wait(50);
					c_wait(10);
					c_var_instance(obj_dw_fcastle_post_party_jail.outfit_marker, "visible", false);
					c_snd_play(snd_straw_drink_long);
					c_wait(15);
					c_terminatekillactors();
				}

				scr_flag_set(1824, scr_flag_get(1824) + 1);
			});

			if (scr_flag_get(1824) == 2) {
				instance_destroy();

				with (obj_dw_fcastle_post_party_jail.outfit_marker)
					instance_destroy();
			}
		}
	}
}

if (con == 0) {
	with (obj_trigger) {
		if (extflag == "cutscene" && place_meeting(x, y, obj_mainchara)) {
			other.con = 2;
			global.interact = 1;
			scr_getchar("ralsei");
			_racaterpillar = scr_makecaterpillar(other.ra_pos3.x, other.ra_pos3.y, 3, 1);
			_racaterpillar.visible = false;
			_racaterpillar.sprite_index = spr_ralsei_butler_walk_up;
			_racaterpillar.fun = 0;
		}
	}
}

if (con == 2) {
	cutscene_master = scr_cutscene_make();
	scr_maincharacters_actors();
	c_sel(ra);
	c_sprite(spr_ralsei_butler_walk_up);
	c_var_instance(ra_marker, "visible", false);
	c_sel_walkdirect(kr, kr_pos1.x, kr_actor.y, 30);
	c_sel_walkdirect(su, su_pos1.x, su_actor.y, 30);
	c_sel(ra);
	c_pannable(true);
	c_pan(cam_region.x, cam_region.y, 30);
	c_wait(30);
	c_speaker("susie");
	c_msgsetloc(0, "\\E7* Ralsei!/%", "obj_dw_fcastle_post_party_jail_slash_Step_0_gml_107_0");
	c_talk_wait();
	c_sel_walkdirect(kr, kr_pos2.x, kr_pos2.y, 30);
	c_sel_walkdirect(su, su_pos2.x, su_pos2.y, 30);
	c_pan(cam_region2.x, cam_region2.y, 30);
	c_wait(30);
	c_speaker("susie");
	c_msgsetloc(0, "\\EK* You^1, uh^1, got turned into a butler again./", "obj_dw_fcastle_post_party_jail_slash_Step_0_gml_117_0");
	c_facenext("ralsei", "n");
	c_msgnextloc("\\En* .../%", "obj_dw_fcastle_post_party_jail_slash_Step_0_gml_119_0");
	c_talk_wait();
	c_sel(ra);
	c_snd_play(snd_smallswing);
	c_sprite(spr_ralsei_butler_walk_right_mad);
	c_wait(1);
	c_sprite(spr_ralsei_butler_walk_down_mad);
	c_wait(1);
	c_sprite(spr_ralsei_butler_walk_left_mad);
	c_wait(1);
	c_sprite(spr_ralsei_butler_walk_up);
	c_wait(1);
	c_snd_play(snd_smallswing);
	c_sprite(spr_ralsei_butler_walk_right_mad);
	c_wait(1);
	c_sprite(spr_ralsei_butler_walk_down_mad);
	c_wait(1);
	c_sprite(spr_ralsei_butler_walk_left_mad);
	c_wait(1);
	c_sprite(spr_ralsei_butler_walk_up);
	c_wait(1);
	c_snd_play(snd_smallswing);
	c_sprite(spr_ralsei_butler_walk_right_mad);
	c_wait(1);
	c_sprite(spr_ralsei_annoyed_down);
	c_wait(1);
	c_sprite(spr_ralsei_walk_annoyed_left);
	c_wait(1);
	c_sprite(spr_ralsei_walk_up);
	c_wait(1);
	outfit_marker = scr_marker_centered(640, ra_pos3.y + 20, 5877, 2, 2, undefined, undefined, undefined, ra_actor.depth + 2000);
	outfit_marker.visible = false;

	flip_func = function() {
		if (vspeed > 0 && y > 195) {
			y = 195;
			snd_play(snd_splash);
			snd_play(snd_splash, 0.7, 0.6);
			instance_create_depth(x, y + 20, 4900, obj_utwaterpillar);
			sprite_index = spr_suit_wet;
			speed = 0;
			gravity = 0;
			image_alpha = 0.2;
			y += 20;
			scr_lerpvar("image_alpha", 0.2, 0.8, 30);
			scr_lerpvar("y", y, 195, 30, 2, "out");
		}
	};

	outfit_marker.step_func = method(outfit_marker.id, flip_func);
	c_customfunc(function() {
		with (outfit_marker) {
			visible = true;
			gravity = 0.85;
			vspeed = -12;
		}
	});
	c_wait(60);
	c_sel_sprite(ra, 6579);
	c_sel_walkdirect(ra, ra_pos2.x, ra_pos2.y, 30);
	c_autofacing(false);
	c_wait(31);
	c_sel_sprite(ra, 7345);
	c_sel_sprite(su, 7447);
	c_speaker("susie");
	c_msgsetloc(0, "\\EK* Okay^1, yeah^1. We don't have to talk about that./%", "obj_dw_fcastle_post_party_jail_slash_Step_0_gml_189_0");
	c_talk_wait();
	c_actortokris();
	c_actortocaterpillar();
	c_panobj(1200, 30);
	c_wait(31);
	c_pannable(false);
	c_terminatekillactors();
	con = 3;
}

if (con == 3 && !i_ex(cutscene_master)) {
	global.interact = 0;

	if (plot_check_on)
		global.plot = plot_on_completion;

	con = 99;

	with (obj_savepoint) {
		if (x < (room_width / 2))
			instance_destroy();
	}
}

with (obj_trigger) {
	if (extflag == "backtrack" && place_meeting(x, y, obj_mainchara)) {
		other.walkedleft = true;

		with (obj_mainchara)
			x = other.bbox_right + 1;

		global.interact = 1;
		scr_speaker("no_name");
		msgsetloc(0, "* (Best to let Seth enjoy the prize.)/%", "obj_dw_fcastle_post_party_jail_slash_Step_0_gml_231_0");
		d_make();
	}
}

if (walkedleft == true && !d_ex()) {
	global.interact = 0;
	walkedleft = false;
}
