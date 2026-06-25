if (variable_instance_exists(id, "back_spr")) {
	with (back_spr)
		instance_destroy();

	with (top_wall)
		instance_destroy();
}
