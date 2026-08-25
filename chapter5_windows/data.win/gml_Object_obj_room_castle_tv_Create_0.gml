con = -1;
customcon = 0;
var counter_marker = scr_dark_marker(640, 240, spr_dw_ranking_counter);

with (counter_marker)
	scr_depth();

zapper_marker = scr_dark_marker(662, 126, spr_npc_zapper_talk);
zapper_marker.depth = counter_marker.depth + 10;
zapper_talk_active = false;
zapper_readable = instance_create(zapper_marker.x + 40, zapper_marker.y + 100, obj_readable_room1);

with (zapper_readable) {
	image_xscale = 2;
	image_yscale = 2;
	extflag = "zapper";
}

var mike_door = instance_create(0, 0, obj_room_castle_tv_mike_door);

if (!scr_recruited_all_in_chapter(3)) {
	var door_marker = scr_dark_marker(400, 170, spr_dw_castle_tv_door_caution);

	with (door_marker)
		scr_depth();

	var door_block = instance_create(400, 240, obj_solidblocksized);

	with (door_block)
		image_xscale = 4;

	var door_readable = instance_create(door_block.x, door_block.y, obj_readable_room1);

	with (door_readable) {
		image_xscale = 8;
		extflag = "rhythm_closed";
	}

	with (zapper_marker)
		instance_destroy();

	var note_marker = scr_dark_marker(counter_marker.x + 70, counter_marker.y, spr_church_letter_alvin);
	note_marker.depth = counter_marker.depth - 10;

	with (zapper_readable) {
		image_xscale = 2;
		image_yscale = 2;
		extflag = "desk_empty";
	}
}
