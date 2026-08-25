function scr_destroy_writers(arg0 = -4) {
	if (arg0 == -4) {
		with (obj_writer)
			instance_destroy();

		exit;
	}

	with (obj_writer) {
		if (!variable_instance_exists(id, arg0))
			instance_destroy();
	}
}
