con = -1;
customcon = 0;
times_talked = 0;

if (global.flag[1324] == 0) {
	layer_destroy("GIVE_DEPTH");
	layer_destroy("OBJECTS_FESTIVAL");
	layer_set_visible("ASSETS_Festival_5000", false);
	layer_set_visible("ASSETS_Festival_5100", false);
	layer_set_visible("ASSETS_Festival_church", false);
	layer_set_visible("ASSETS_Festival_990000", false);
	scr_manage_sunstate(1);
} else {
	if (global.flag[1324] == 2) {
		scr_manage_sunstate(2);
		layer_set_visible("ASSETS_Evening_Trees_overlay", true);
		layer_set_visible("ASSETS_Evening_Trees_overlay_back", true);
		layer_set_visible("ASSETS_Evening_buildings_shadows", true);
		layer_set_visible("ASSETS_Evening_buildings_shadow_fore", true);

		with (obj_festival_confetti)
			instance_destroy();

		with (scr_marker_ext(440, 440, spr_festival_flowers_hydrangea_shadowbake, undefined, undefined, undefined, undefined, undefined, 5050))
			sunshadows_exclude = true;

		with (scr_marker_ext(390, 450, spr_festival_flowers_tulips_shadowbake, undefined, undefined, undefined, undefined, undefined, 5050))
			sunshadows_exclude = true;

		shadow_marker1 = scr_makemarker_fromstruct(findspriteinfo(spr_festival_townhall_2, "ASSETS_Festival_5000"), true);
		shadow_marker2 = scr_makemarker_fromstruct(findspriteinfo(spr_festival_townhall_3, "ASSETS_Festival_5000"), true);

		with (shadow_marker1)
			scr_addtoselfshadows(true, id, false, false);

		with (shadow_marker2)
			scr_addtoselfshadows(true, id, false, false);
	}

	depthsorter = instance_create_layer(0, 0, "OBJECTS_FESTIVAL", obj_depthsorter_lw);
}

if (scr_sideb_active()) {
	var church_block = instance_create(280, 286, obj_solidblockLight);

	with (church_block) {
		image_xscale = 2;
		image_yscale = 2;
	}

	var church_readable = instance_create(280, 280, obj_readable_room1);

	with (church_readable) {
		extflag = "w_church_door";
		image_xscale = 2;
		image_yscale = 2;
	}

	var rudy_event = instance_create(0, 0, obj_town_church_rudy);
	var cauldron_readable = instance_create(344, 325, obj_readable_room1);

	with (cauldron_readable)
		extflag = "church_cauldron";

	var pumpkin_readable = instance_create(250, 330, obj_readable_room1);

	with (pumpkin_readable)
		extflag = "church_pumpkin";
} else if (scr_flag_get(1324) == 1) {
	var rudy_event = instance_create(0, 0, obj_town_church_rudy);
	var cauldron_readable = instance_create(344, 325, obj_readable_room1);

	with (cauldron_readable)
		extflag = "church_cauldron";

	var pumpkin_readable = instance_create(250, 330, obj_readable_room1);

	with (pumpkin_readable)
		extflag = "church_pumpkin";
}

show_convo = function(arg0, arg1 = 0) {
	times_talked = arg1;

	switch (arg0) {
		case "w_church_door":
			con = 10;
			break;

		case "church_cauldron":
			con = 20;

			if (scr_sideb_active()) {
				con = 22;

				if (times_talked > 0)
					con = 24;
			}

			break;

		case "church_pumpkin":
			if (scr_sideb_active()) {
				con = 42;

				if (times_talked > 0)
					con = 44;
			} else if (scr_have_jackenstein()) {
				con = 30;

				if (scr_flag_get(1754) > 0)
					con = 35;
			} else {
				con = 40;
			}

			break;
	}
};
