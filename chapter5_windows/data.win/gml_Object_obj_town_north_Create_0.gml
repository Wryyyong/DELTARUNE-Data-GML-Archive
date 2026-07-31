con = -1;
customcon = 0;
beach_prompt = false;
leave_prompt = false;
times_talked = 0;
_trigger = -4;
_triggered_amount = 0;
_asgore_truck = scr_marker_ext(1300, 160, spr_festival_flowerking_truck_figure);

with (_asgore_truck)
	scr_depth();

layer_set_visible("ASSETS_Festival_Night", false);

if (global.plot >= 390 && global.plot < 395)
	scr_flag_set(1324, 2);

if (global.flag[1324] == 0) {
	layer_set_visible("ASSETS_Morning_Boxes", true);
	layer_destroy("OBJECTS_FESTIVAL");
	layer_destroy("OBJECTS_FESTIVAL_COLLISION");
	layer_destroy("OBJECTS_NIGHT_COLLISION");
	layer_set_visible("ASSETS_Festival_5300", false);
	layer_set_visible("ASSETS_Festival_950000", false);
	layer_set_visible("ASSETS_Festival_990000", false);
	layer_set_visible("DEPTHSORT", false);
	scr_manage_sunstate(1);
} else if (global.flag[1324] == 1) {
	depthsorter = instance_create_layer(0, 0, "OBJECTS_FESTIVAL", obj_depthsorter_lw);
	layer_destroy("OBJECTS_NIGHT_COLLISION");
} else if (global.flag[1324] == 2) {
	depthsorter = instance_create_layer(0, 0, "OBJECTS_FESTIVAL", obj_depthsorter_lw);
	scr_manage_sunstate(2);
	layer_set_visible("ASSETS_Evening_buildings_shadows", true);
	layer_set_visible("ASSETS_Evening_buildings_shadows_2", true);
	layer_set_visible("ASSETS_Evening_Trees_overlay", true);
	layer_set_visible("ASSETS_Evening_Trees_overlay_back", true);
	_asgore_truck.image_index = 1;

	with (obj_festival_confetti)
		instance_destroy();

	layer_destroy("OBJECTS_NIGHT_COLLISION");
} else if (global.flag[1324] == 3) {
	layer_set_visible("ASSETS_Festival_990000", false);
	layer_set_visible("ASSETS_Festival_Night", true);
	layer_set_visible("Town_Shadows_evening_cutout", false);
	layer_set_visible("ASSETS_Festival_5300", false);
	layer_set_visible("DEPTHSORT", false);
	layer_destroy("OBJECTS_FESTIVAL");
	layer_destroy("OBJECTS_FESTIVAL_COLLISION");
	var cart_marker = instance_create(1200, 150, obj_marker_palette);

	with (cart_marker) {
		sprite_index = spr_festival_flowerking_cart_flowers_3_roofless;
		depth = 5300;
		current_palette = 8;
		palette_index = 1;
	}

	var truck_marker = instance_create(1380, 160, obj_marker_palette);

	with (truck_marker) {
		sprite_index = spr_festival_flowerking_truck_nofigure;
		depth = 97880;
		current_palette = 8;
		palette_index = 1;
	}

	var daisies_marker = instance_create(1280, 200, obj_marker_palette);

	with (daisies_marker) {
		sprite_index = spr_festival_flowers_daisies;
		depth = 5300;
		current_palette = 8;
		palette_index = 1;
	}

	with (obj_festival_confetti)
		instance_destroy();
}

if (global.flag[1324] > 0)
	layer_destroy("OBJECTS_MORNING_COLLISION");

if (global.flag[1324] < 3)
	layer_destroy("INSTANCES_LAMPS");

var bratty_window = instance_create(832, 70, obj_readable_room1);
bratty_window.image_xscale = 2.947;
bratty_window.image_yscale = 0.9;
bratty_window.extflag = "town_north_bratty_window";

if (scr_sideb_active()) {
	layer_destroy("OBJECTS_FESTIVAL");

	if (global.plot < 150)
		beach_prompt = true;
	else
		leave_prompt = true;

	var asgore_event = instance_create(0, 0, obj_town_north_asgore);
	var catty_house_event = instance_create(0, 0, obj_town_north_catty_house);
	var door_readable = instance_create(1258, 98, obj_readable_room1);

	with (door_readable)
		extflag = "town_north_flower_shop_w";

	_trigger = instance_create(290, 80, obj_trigger);

	with (_trigger) {
		extflag = "gate_w";
		image_yscale = 20;
	}

	_asgore_truck.sprite_index = spr_festival_flowerking_truck_nofigure;
} else {
	if (scr_flag_get(1324) < 2) {
		with (obj_border_controller)
			show_border(1);

		var asgore_event = instance_create(0, 0, obj_town_north_asgore);

		if (scr_flag_get(1324) == 0) {
			var catti_door = instance_create(527, 66, obj_readable_room1);

			with (catti_door) {
				extflag = "town_north_catti_door";
				image_xscale = 1.6;
				image_yscale = 0.6;
			}

			var catti_window = instance_create(588, 65, obj_readable_room1);

			with (catti_window) {
				extflag = "town_north_catti_window";
				image_xscale = 2.3;
				image_yscale = 0.8;
			}

			var catti_grill = instance_create(676, 44, obj_readable_room1);

			with (catti_grill) {
				extflag = "town_north_catti_grill";
				image_xscale = 2.4;
				image_yscale = 0.9;
			}

			bratty_window = scr_marker(830, 47, spr_bratty_house_morning_eyes);

			with (bratty_window) {
				scr_depth();
				sunshadows_exclude = true;
			}
		} else if (scr_flag_get(1324) == 1) {
			var flowershop_banner_left = scr_marker(1370, 40, spr_festival_hangbanner_3);

			with (flowershop_banner_left) {
				scr_depth();
				image_speed = 0.2;
			}

			var flowershop_banner_right = scr_marker(1400, 40, spr_festival_hangbanner_2);

			with (flowershop_banner_right) {
				scr_depth();
				image_speed = 0.2;
			}

			var bratty_door = instance_create(920, 60, obj_readable_room1);
			bratty_door.image_xscale = 1.5;

			with (obj_doorX)
				instance_destroy();

			var napstablook_event = instance_create(0, 0, obj_town_north_napstablook);
			var catty_house_event = instance_create(0, 0, obj_town_north_catty_house);
			var leave_event = instance_create(0, 0, obj_town_north_leave);

			if (scr_flag_get(349) == 0)
				var berdly_event = instance_create(0, 0, obj_town_north_berdly);

			if (scr_flag_get(1402) > 0) {
				con = 0;

				with (obj_doorAny) {
					if (x < 0)
						instance_destroy();
				}

				var gate_block = instance_create(-20, 90, obj_solidblockLight);

				with (gate_block) {
					visible = 1;
					image_yscale = 8;
				}
			}

			if (scr_flag_get(1344) == 0)
				beach_prompt = true;
			else
				leave_prompt = true;
		}
	} else if (scr_flag_get(1324) == 2) {
		var catty_house_event = instance_create(0, 0, obj_town_north_catty_house);
	} else if (scr_flag_get(1324) == 3) {
		with (bratty_window)
			instance_destroy();

		with (_asgore_truck)
			instance_destroy();
	}

	if (global.plot >= 190 && global.plot < 200) {
		layer_destroy("Town_Shadows_evening_carts");
		var lw21_event = instance_create(0, 0, obj_ch5_LW21);
		_asgore_truck.sprite_index = spr_festival_flowerking_truck_nofigure;
	}

	if (global.plot >= 390 && global.plot < 395) {
		layer_destroy("Town_Shadows_evening_carts");
		var dw19a_event = instance_create(0, 0, obj_ch5_DW19A);
		_asgore_truck.sprite_index = spr_festival_flowerking_truck_nofigure;
	}

	if (global.plot >= 560)
		var lwf02_event = instance_create(0, 0, obj_ch5_LWF02);
}

show_convo = function(arg0, arg1) {
	times_talked = arg1;

	switch (arg0) {
		case "town_north_catti_door":
			con = 100;
			break;

		case "town_north_catti_window":
			con = 110;
			break;

		case "town_north_catti_grill":
			con = 120;
			break;

		case "town_north_bratty_window":
			con = 130;
			break;

		case "town_north_flower_shop_w":
			con = 140;

			if (times_talked > 0)
				con = 145;

			break;
	}
};
