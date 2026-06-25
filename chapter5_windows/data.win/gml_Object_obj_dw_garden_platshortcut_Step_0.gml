if (scr_trigcheck_ext("zenlooker_stays", 910))
	zenlooker_stays = true;

var mode = obj_platswap.mode;

with (npc_zenlooker) {
	if (mode == 1 && other.last_mode == 0) {
		with (marker)
			scr_plat_depthcast();
	} else if (mode == 0 && other.last_mode == 1) {
		scr_depth();
	}
}

last_mode = mode;
