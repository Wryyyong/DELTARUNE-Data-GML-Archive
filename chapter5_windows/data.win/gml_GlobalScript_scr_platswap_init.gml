function scr_platswap_init(arg0 = undefined, arg1 = true) {
	if (!instance_exists(obj_platswap))
		return -4;

	if (!instance_exists(obj_platswap_helper))
		instance_create(0, 0, obj_platswap_helper);

	var _helper = 658;

	if (arg0 == undefined) {
		ignore_yorigin = 0;

		if (!variable_instance_exists(id, "force_yplat"))
			force_yplat = false;

		with (_helper)
			init_platswap(other.id, arg1);

		return _helper;
	}

	if (instance_exists(arg0)) {
		with (arg0) {
			if (!variable_instance_exists(id, "force_yplat"))
				force_yplat = false;

			ignore_yorigin = 0;

			with (_helper)
				init_platswap(arg0.id, arg1);

			return _helper;
		}
	}
}

function scr_platswap_init_alt(arg0 = id, arg1 = true) {
	if (!instance_exists(obj_platswap))
		return -4;

	if (!instance_exists(obj_platswap_helper))
		instance_create(0, 0, obj_platswap_helper);

	if (instance_exists(arg0)) {
		with (arg0) {
			ignore_yorigin = 1;

			if (!variable_instance_exists(id, "force_yplat"))
				force_yplat = false;

			with (_helper)
				init_platswap(other.id, arg1);

			return _helper;
		}
	}
}

function scr_plat_make_pauseable(arg0 = id) {
	if (!instance_exists(obj_platswap))
		return -4;

	if (!instance_exists(obj_plat_pausing_helper))
		instance_create(0, 0, obj_plat_pausing_helper);

	with (obj_plat_pausing_helper)
		add_object(arg0);
}
