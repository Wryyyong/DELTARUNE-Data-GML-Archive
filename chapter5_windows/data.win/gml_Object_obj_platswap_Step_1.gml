if (!floortex_generated) {
	scr_addtosunshadows(954);

	with (obj_plat_floortex_FLOOR)
		initialize();

	with (obj_platswap_helper)
		init_platmode_all();

	floortex_generated = true;
}
