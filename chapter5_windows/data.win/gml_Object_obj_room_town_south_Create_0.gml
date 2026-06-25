if (global.flag[1324] == 0) {
	layer_set_visible("ASSETS_Morning_Boxes", true);
	layer_destroy("OBJECTS_FESTIVAL");
	layer_destroy("OBJECT_NIGHT_COLLISION");
	layer_set_visible("ASSETS_Festival_5000", false);
	layer_set_visible("ASSETS_Festival_5100", false);
	layer_set_visible("ASSETS_Festival_980000", false);
	layer_set_visible("ASSETS_Festival_990000", false);
	layer_set_visible("ASSETS_Festival_995000", false);
	layer_set_visible("ASSETS_Festival_Night", false);
	layer_set_visible("DEPTHSORT", false);

	if (global.lang == "ja")
		layer_set_visible("ASSETS_Shadows_buildings_ja", true);

	layer_set_visible("DEPTHSORT", false);
	scr_manage_sunstate(1);
} else if (global.flag[1324] == 1) {
	depthsorter = instance_create_layer(0, 0, "OBJECTS_FESTIVAL", obj_depthsorter_lw);
	layer_destroy("OBJECT_NIGHT_COLLISION");
	layer_set_visible("ASSETS_Festival_Night", false);
} else if (global.flag[1324] == 2) {
	depthsorter = instance_create_layer(0, 0, "OBJECTS_FESTIVAL", obj_depthsorter_lw);
	scr_manage_sunstate(2);
	layer_set_visible("ASSETS_Evening_Trees_overlay", true);
	layer_set_visible("ASSETS_Evening_Trees_overlay_back", true);
	layer_set_visible("ASSETS_Evening_buildings_shadows", true);

	with (obj_festival_confetti)
		instance_destroy();

	layer_destroy("OBJECT_NIGHT_COLLISION");
	layer_set_visible("ASSETS_Festival_Night", false);
} else if (global.flag[1324] == 3) {
	layer_destroy("OBJECTS_FESTIVAL");
	layer_set_visible("ASSETS_Festival_Night", true);
	layer_set_visible("DEPTHSORT", false);
	layer_set_visible("ASSETS_Festival_5000", false);
	layer_set_visible("ASSETS_Festival_5100", false);
	layer_set_visible("ASSETS_Festival_980000", false);
	layer_set_visible("ASSETS_Festival_990000", false);
	layer_set_visible("ASSETS_Festival_995000", false);
}

if (global.flag[1324] > 0)
	layer_destroy("OBJECTS_MORNING_COLLISION");

if (global.flag[1324] < 3)
	layer_destroy("INSTANCES_LAMPS");

var book_pile = scr_marker(1001, 87, spr_festival_books);

with (book_pile) {
	sunshadows_exclude = true;
	scr_depth();
}

var books_blocker = instance_create(book_pile.x, book_pile.y + 10, obj_solidblockLight);

with (books_blocker)
	image_xscale = 1.6;

var _save_point = instance_create(921, 96, obj_savepoint);

with (_save_point) {
	scr_depth();
	scr_addtoselfshadows(false);
}

if (scr_flag_get(1324) == 0) {
	var mascot_npc = scr_marker(588, 68, spr_npc_icemascot_fake);

	with (mascot_npc) {
		sprite_index = spr_npc_icemascot_fake;
		image_speed = 0.2;
		sunshadows_exclude = true;
		scr_depth();
	}

	var burgerpants_marker = scr_marker_fancy(767, 103, 2586);

	with (burgerpants_marker) {
		scr_depth();
		scr_addtoselfshadows();
	}

	var burgerpants_readable = instance_create(burgerpants_marker.x + 4, burgerpants_marker.y + 40, obj_readable_room1);

	with (burgerpants_readable) {
		extflag = "burgerpants_morning";
		image_xscale = 1;
		image_yscale = 0.5;
	}

	var burgerpants_solid = instance_create(burgerpants_marker.x, burgerpants_marker.y + 30, obj_solidblockLight);

	with (burgerpants_solid) {
		image_xscale = 1.5;
		image_yscale = 1;
	}

	var books_readable = instance_create(book_pile.x + 10, book_pile.y + 10, obj_readable_room1);

	with (books_readable)
		extflag = "library_books";
} else if (scr_flag_get(1324) == 1) {
	var tako_event = instance_create(0, 0, obj_town_south_tako);
	var strength_event = instance_create(0, 0, obj_town_south_strength);
	var dunk_event = instance_create(0, 0, obj_town_south_dunk_tank);
	var books_readable = instance_create(book_pile.x + 10, book_pile.y + 10, obj_readable_room1);

	with (books_readable)
		extflag = "library_books";
} else if (scr_flag_get(1324) == 2) {
	var tako_event = instance_create(0, 0, obj_town_south_tako);
	var strength_event = instance_create(0, 0, obj_town_south_strength);
	var dunk_event = instance_create(0, 0, obj_town_south_dunk_tank);
	var books_readable = instance_create(book_pile.x + 10, book_pile.y + 10, obj_readable_room1);

	with (books_readable)
		extflag = "library_books";

	if (scr_sideb_active()) {
		with (_save_point)
			instance_destroy();
	}
} else if (scr_flag_get(1324) == 3) {
	with (obj_festival_confetti)
		instance_destroy();

	var town_bg = instance_create(0, 0, obj_ch5_LWF02_bg);
	var town_convo = instance_create(0, 0, obj_ch5_LWF_town_south);

	with (book_pile)
		instance_destroy();

	with (books_blocker)
		instance_destroy();

	with (_save_point)
		instance_destroy();
}
