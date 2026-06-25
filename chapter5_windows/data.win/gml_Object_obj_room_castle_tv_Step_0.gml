if (con < 0)
	exit;

if (zapper_talk_active) {
	var stop_anim = false;

	with (obj_writer) {
		if (halt > 0)
			stop_anim = true;
	}

	zapper_marker.image_speed = stop_anim ? 0 : 0.2;
	zapper_marker.image_index = stop_anim ? 0 : zapper_marker.image_index;
}

if (con == 0 && !d_ex()) {
	con = 10;
	zapper_talk_active = true;
	global.interact = 1;
	zapper_marker.image_speed = 0.2;
	scr_speaker("no_name");
	msgsetloc(0, "* Hello^1, boss. Welcome to TV STUDIO./", "obj_room_castle_tv_slash_Step_0_gml_30_0");
	msgnextloc("* Here you can play various MiniGames./", "obj_room_castle_tv_slash_Step_0_gml_31_0");
	msgnextloc("* They have no effect on anything^1, so just enjoy yourself and relax!/%", "obj_room_castle_tv_slash_Step_0_gml_32_0");
	var d = d_make();
}

if (con == 10 && !d_ex()) {
	con = -1;
	global.interact = 0;
	zapper_talk_active = false;

	with (zapper_marker) {
		image_speed = 0;
		image_index = 0;
	}
}
