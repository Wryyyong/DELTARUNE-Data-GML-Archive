if (scr_sideb_active()) {
	if (global.tempflag[55] == 1) {
		global.interact = 1;

		with (obj_mainchara) {
			cutscene = 1;
			freeze = 1;
			visible = 0;
		}

		layer_set_visible("ASSETS_Festival", false);
		layer_set_visible("ASSETS_NPCS_Festival", false);
		camera_setxy(160, 40);
		instance_destroy();
		exit;
	}
} else {
	adjust_depth = function(arg0) {
		var marker_list = [];
		var npc_list = "";
		var _elements = layer_get_all_elements(arg0);

		for (var i = 0; i < array_length(_elements); i++) {
			var element = _elements[i];
			var element_marker = scr_marker(layer_sprite_get_x(element), layer_sprite_get_y(element), layer_sprite_get_sprite(element));
			element_marker.image_speed = 0;

			with (element_marker)
				scr_depth();

			marker_list[array_length(marker_list)] = element_marker;
		}

		layer_set_visible(arg0, false);
		return marker_list;
	};

	if (scr_flag_get(1324) == 1) {
		layer_set_visible("ASSETS_Festival", true);
		adjust_depth("ASSETS_Festival");
		var pizza_event = instance_create(0, 0, obj_noellehouse_festival);

		if (scr_flag_get(1402) == 0) {
			layer_set_visible("ASSETS_NPCS_Festival", true);
			var npc_list = adjust_depth("ASSETS_NPCS_Festival");
			pizza_event.set_npcs(npc_list);
		} else {
			layer_set_visible("ASSETS_NPCS_Festival", false);
		}
	} else {
		layer_set_visible("ASSETS_Festival", false);
		layer_set_visible("ASSETS_NPCS_Festival", false);
		layer_destroy("COLLISION_Festival");
	}
}
