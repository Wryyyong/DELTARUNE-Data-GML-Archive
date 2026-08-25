layer_set_visible("DEBUG_ASSETS", 0);
layer_set_visible("NPCs", 0);
con = 0;
timer = 0;
init = 0;
cover_alpha = 0.5;
lastplot = global.flag[1454];
snd_murmur = -4;
depth = 10000;
darken_surface = -4;
npc_floradinn = scr_makenpc_fromasset(findsprite(spr_floradin_postflattened_flipped, "NPCs"));
npc_floradinn.issolid = false;

if (global.flag[1454] >= 40) {
	if (global.flag[1454] >= 100)
		npc_floradinn.marker.sprite_index = spr_floradin_postflattened_flipped_swordmelt;

	npc_floradinn.marker.image_xscale *= 1.25;
	npc_floradinn.x -= 30;
}

scr_setnpclogic(npc_floradinn, {}, function(arg0) {
	if (global.flag[1454] == 100) {
		if (arg0) {
			scr_speaker("no_name");
			msgsetloc(0, "* Because it was buuuuuuuuutter./%", "obj_dw_fcastle_blueroom_slash_Create_0_gml_55_0");
		} else {
			scr_speaker("no_name");
			msgsetloc(0, "* My sword melted./%", "obj_dw_fcastle_blueroom_slash_Create_0_gml_58_0");
		}
	} else if (global.flag[1454] >= 40) {
		if (arg0) {
			scr_speaker("no_name");
			msgsetloc(0, "* I forgot if you talked to me^1, but I think you're in trouble./%", "obj_dw_fcastle_blueroom_slash_Create_0_gml_63_0");
		} else {
			scr_speaker("no_name");
			msgsetloc(0, "* I didn't take any of that in^1, but I think you're in trouble./%", "obj_dw_fcastle_blueroom_slash_Create_0_gml_66_0");
		}
	} else if (arg0) {
		scr_speaker("no_name");
		msgsetloc(0, "* Also^1, I replaced my sword with a big stick of butter./", "obj_dw_fcastle_blueroom_slash_Create_0_gml_71_0");
		msgnextloc("* And I been liiiicking it./%", "obj_dw_fcastle_blueroom_slash_Create_0_gml_72_0");
	} else {
		scr_speaker("no_name");
		msgsetloc(0, "* Me^1? I like to get totally smashed before the show./", "obj_dw_fcastle_blueroom_slash_Create_0_gml_75_0");
		msgnextloc("* It's not legal^1, but as long as the law doesn't know.../%", "obj_dw_fcastle_blueroom_slash_Create_0_gml_76_0");
	}
});
npc_sheary_l = -4;
npc_sheary_r = -4;

if (global.flag[1454] < 100) {
	snd_murmur = snd_loop(snd_crowd_murmur);
	snd_volume(snd_murmur, 0.5, 1);
	npc_sheary_l = scr_makenpc_fromasset(findsprite(spr_scissordancer_idle, "NPCs", c_red));
	npc_sheary_l.marker.image_blend = c_white;
	npc_sheary_l.issolid = false;
	scr_setnpclogic(npc_sheary_l, {
		animspeed: 0.15,
		alwaysanimate: true
	}, function(arg0) {
		if (global.flag[1454] >= 40) {
			scr_speaker("no_name");
			msgsetloc(0, "* Perm-form-nance.\n* Wonder-full./%", "obj_dw_fcastle_blueroom_slash_Create_0_gml_93_0");
		} else {
			scr_speaker("no_name");
			msgsetloc(0, "* Our-Instructor^1,\n* Dance-In-Love!\n* Watch-quietly./%", "obj_dw_fcastle_blueroom_slash_Create_0_gml_96_0");
		}
	});
	npc_sheary_r = scr_makenpc_fromasset(findsprite(spr_scissordancer_idle, "NPCs", c_lime));
	npc_sheary_r.marker.image_blend = c_white;
	npc_sheary_r.issolid = false;
	scr_setnpclogic(npc_sheary_r, {
		animspeed: 0.15,
		alwaysanimate: true
	}, function(arg0) {
		if (global.flag[1454] >= 40) {
			scr_speaker("no_name");
			msgsetloc(0, "* Blue-is-love.\n* Love-is-multitudes./%", "obj_dw_fcastle_blueroom_slash_Create_0_gml_105_0");
		} else {
			scr_speaker("no_name");
			msgsetloc(0, "* Sssss-hhhhh!\n* Show-is-Starting.../%", "obj_dw_fcastle_blueroom_slash_Create_0_gml_108_0");
		}
	});
} else {
	scr_musicer("blue_flower.ogg");
	scr_miniface_init_flowers();
	npc_blue = scr_makenpc_fromasset(findsprite(spr_blue_butterfly, "NPCs"));
	scr_setnpclogic(npc_blue, {
		animspeed: 0.2,
		alwaysanimate: true
	}, function(arg0) {
		scr_speaker("bluef");
		msgsetloc(0, "\\Ey* Asgore..^1. I prepared my dance for him^1, but.../", "obj_dw_fcastle_blueroom_slash_Create_0_gml_117_0");
		msgnextloc("\\Ey* Should he pay no heed^1, I shall dance for myself!/%", "obj_dw_fcastle_blueroom_slash_Create_0_gml_118_0");
	});
	npc_yellow = scr_makenpc_fromasset(findsprite(spr_yellow_butterfly, "NPCs"));
	scr_setnpclogic(npc_yellow, {
		animspeed: 0.2,
		alwaysanimate: true
	}, function(arg0) {
		if (arg0) {
			scr_speaker("yellow");
			msgsetsubloc(0, "~1* Long as that Floradinn don't~2lick 'em.../%", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_blueroom_slash_Create_0_gml_124_0");
		} else {
			scr_speaker("yellow");
			msgsetsubloc(0, "~1* I hope my wings doesn'ts~2melts./", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_blueroom_slash_Create_0_gml_129_0");
			msgnextsubloc("~1* On accounts of 'ems bein'~2butter's fly wings./%", (global.lang == "ja") ? "\\m4\t\t\t" : "\\m4\t\t", (global.lang == "ja") ? "&\t\t\t\t" : "&\t\t", "obj_dw_fcastle_blueroom_slash_Create_0_gml_130_0");
		}
	});
}
