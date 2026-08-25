con = -1;
customcon = 0;
shadow_con = 0;

if (scr_sideb_active()) {
	var door_solid = instance_create(150, 170, obj_solidblockLight);

	with (door_solid)
		image_xscale = 2;

	var door_readable = instance_create(150, 175, obj_readable_room1);

	with (door_readable)
		extflag = "w_krisyard_door";

	if (global.plot < 105) {
		scr_flag_set(1324, 2);
		var lw02w_event = instance_create(0, 0, obj_ch5_LW02W);
	}
}

show_convo = function(arg0, arg1) {
	switch (arg0) {
		case "w_krisyard_door":
			con = 10;
			break;

		case "w_krisyard_susie":
			con = 10;
			break;
	}
};

if (global.flag[1324] == 0) {
	scr_manage_sunstate(1);
} else if (global.flag[1324] == 1) {
	depthsorter = instance_create_layer(0, 0, "OBJECTS_FESTIVAL", obj_depthsorter_lw);
} else if (global.flag[1324] == 2) {
	layer_set_visible("ASSETS_Evening_buildings_shadows", true);
	scr_manage_sunstate(2);
	layer_set_visible("ASSETS_Evening_Trees_overlay", true);
	layer_set_visible("ASSETS_Evening_Trees_overlay_back", true);
}
