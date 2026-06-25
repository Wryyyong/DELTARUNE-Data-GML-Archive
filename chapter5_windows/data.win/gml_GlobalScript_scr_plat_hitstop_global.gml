function scr_plat_hitstop_global(arg0) {
	with (obj_plat_game)
		hitstop = max(arg0, hitstop);
}
