if (!init) {
	init = true;

	if (dog)
		_act = scr_configure_platmode_act(doghook, "dog", menu_name, menu_desc);
	else
		_act = scr_configure_platmode_act(ralseihook, "ra", menu_name, menu_desc);

	if (can_cut_down) {
		_actsu = scr_configure_platmode_act(susieblast, "su", menu_name_su, menu_desc_su);
		_actsu.active = false;
	}

	if (has_shrub)
		has_shrub = false;
}
