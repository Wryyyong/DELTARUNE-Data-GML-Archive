con = -1;
var cauldron_npc = instance_create(560, 240, obj_npc_room_animated);

with (cauldron_npc) {
	extflag = "castle_1f_cauldron";
	sprite_index = spr_castle_cauldron;
	depthcancel = 1;
	scr_depth();
	depth += 250;
}

if (global.chapter == 5) {
	with (cauldron_npc) {
		x = 760;
		y = 235;
		depth = 99000;
	}

	with (obj_castle_cauldron_glow)
		visible = 0;

	var lw07_event = instance_create(0, 0, obj_ch5_LW07);
}
