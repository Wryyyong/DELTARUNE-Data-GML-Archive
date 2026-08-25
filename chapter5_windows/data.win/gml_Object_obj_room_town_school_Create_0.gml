con = -1;

if (scr_sideb_active()) {
	if (global.tempflag[55] == 1) {
		global.interact = 1;

		with (obj_doorB)
			instance_destroy();

		with (obj_doorAny)
			instance_destroy();

		with (obj_mainchara) {
			cutscene = 1;
			freeze = 1;
			visible = 0;
			x = 380;
			y = 110;
		}

		instance_destroy();
		exit;
	} else {
		var school_block = instance_create(360, 110, obj_solidblockLight);

		with (school_block) {
			image_xscale = 2;
			image_yscale = 2;
		}

		var school_readable = instance_create(360, 110, obj_readable_room1);

		with (school_readable) {
			extflag = "w_school_door";
			image_xscale = 2;
			image_yscale = 2;
		}

		if (scr_sideb_active()) {
			if (scr_flag_get(1809) == 0)
				var shining_event = instance_create(275, 175, obj_town_w_shining);
		}
	}
} else if (scr_flag_get(1324) == 3) {
	var town_bg = instance_create(0, 0, obj_ch5_LWF02_bg);
	var town_convo = instance_create(0, 0, obj_ch5_LWF_town_school);
} else if (global.plot >= 100) {
	if (global.plot == 100) {
		var lw11_event = instance_create(0, 0, obj_ch5_LW11A);

		with (obj_caterpillarchara)
			scr_caterpillar_interpolate();
	}

	var door_block = instance_create(360, 130, obj_solidblock);

	with (door_block)
		image_xscale = 2;

	var door_readable = instance_create(360, 130, obj_readable_room1);

	with (door_readable) {
		image_xscale = 2;
		extflag = "doors_blocked";
	}
}

show_convo = function(arg0) {
	switch (arg0) {
		case "w_school_door":
			con = 20;
			break;
	}
};

if (global.flag[1324] != 1) {
	if (global.flag[1324] == 0) {
		scr_manage_sunstate(1);
		layer_set_visible("ASSETS_Festival_Night", false);
	} else if (global.flag[1324] == 2) {
		scr_manage_sunstate(2);
		layer_set_visible("ASSETS_Evening_Trees_overlay", true);
		layer_set_visible("ASSETS_Evening_Trees_overlay_back", true);
		layer_set_visible("ASSETS_Evening_buildings_shadows", true);
		layer_set_visible("ASSETS_Festival_Night", false);
	} else if (global.flag[1324] == 3) {
		layer_set_visible("ASSETS_Festival_Night", true);
	}
}
