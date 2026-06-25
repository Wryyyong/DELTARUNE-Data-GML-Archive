if (scr_flag_get(710) == 2 && scr_flag_get(1458) == 0) {
	var ralsei_door = scr_dark_marker(411, 124, spr_dw_door_ralsei_upgrade);
	ralsei_door.depth = 800000;
} else {
	var ralsei_door = scr_dark_marker(440, 158, spr_dw_door_ralsei);
	ralsei_door.depth = 800000;
	var room_event = instance_create(0, 0, obj_ch4_PDC06A);
}
