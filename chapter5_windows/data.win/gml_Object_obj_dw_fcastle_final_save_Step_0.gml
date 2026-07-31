if (!init) {
	init = true;

	with (obj_shortcut_door)
		reflect_jump_y = -6;

	with (obj_castlereflect_manager)
		add_reflection(1205);
}
