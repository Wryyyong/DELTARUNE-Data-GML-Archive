with (obj_border_controller)
	hide_border();

layer_set_visible("WEIRD", false);

if (global.flag[1324] != 1) {
	if (global.flag[1324] == 0) {
		scr_manage_sunstate(1);
	} else {
		scr_manage_sunstate(2);

		with (obj_wave_fx)
			sprite_index = spr_leaves_shaking_sunset;

		layer_set_visible("ASSETS_BEACH_SUNSET_970000", true);
		layer_set_visible("ASSETS_BEACH_SUNSET_5000", true);
		layer_set_visible("ASSETS_BEACH_COVERUP", false);

		with (obj_lutshader)
			depth = 970010;
	}
}

if (scr_sideb_active()) {
	if (global.plot >= 160) {
		var inst = 494;
		var lw20w_event = instance_create(0, 0, inst);

		with (obj_npc_sign)
			instance_destroy();
	}
} else if (global.plot >= 150 && global.plot < 190) {
	var lw20_event = instance_create(0, 0, obj_ch5_LW20);
} else if (global.plot >= 190) {
	with (obj_npc_sign)
		instance_destroy();

	var table_marker_left = scr_marker(80, 135, spr_lw_beach_bg_table);

	with (table_marker_left)
		scr_depth();

	var table_collider_left = instance_create(table_marker_left.x, table_marker_left.y + 10, obj_solidblockLight);

	with (table_collider_left) {
		image_xscale = 3.3;
		image_yscale = 4;
	}

	var table_readable_left = instance_create(table_marker_left.x, table_marker_left.y + 10, obj_readable_room1);

	with (table_readable_left) {
		extflag = "beach_table";
		image_xscale = 3.3;
		image_yscale = 4;
	}

	var table_marker_right = scr_marker(160, 166, spr_lw_beach_bg_table);

	with (table_marker_right)
		scr_depth();

	var table_collider_right = instance_create(table_marker_right.x, table_marker_right.y + 10, obj_solidblockLight);

	with (table_collider_right) {
		image_xscale = 3.3;
		image_yscale = 4;
	}

	var table_readable_right = instance_create(table_marker_right.x, table_marker_right.y + 10, obj_readable_room1);

	with (table_readable_right) {
		extflag = "beach_table";
		image_xscale = 3.3;
		image_yscale = 4;
	}
}
