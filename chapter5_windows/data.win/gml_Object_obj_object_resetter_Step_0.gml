if (keyboard_check_pressed(ord("E"))) {
	with (obj_plat_orangewall)
		other.source_object = id;

	source_variables = variable_instance_get_names(source_object);
	var i;

	for (i = 0; i < array_length(source_variables); i++) {
		var _varname = source_variables[i];
		var _varinst = variable_instance_get(source_object, _varname);

		if (!is_method(_varinst)) {
			variable_instance_set(id, _varname, _varinst);
			scr_debug_print(_varname + " = " + string(_varinst));
		}
	}

	scr_debug_print("saved " + string(i) + " variables");
	scr_spritematch(source_object);
	obj_info.speed = source_object.speed;
	obj_info.visible = source_object.visible;
	obj_info.friction = source_object.friction;
	obj_info.gravity = source_object.gravity;
	obj_info.image_speed = source_object.image_speed;
	this_init = true;
}

if (this_init && keyboard_check_pressed(ord("Q"))) {
	instance_destroy(source_object);

	if (!i_ex(source_object)) {
		source_object = instance_create(x, y, obj_plat_orangewall);
		scr_debug_print("object replaced");
	} else {
		scr_debug_print("object restored");
	}

	var i;

	for (i = 0; i < array_length(source_variables); i++) {
		var _varname = source_variables[i];
		var _varinst = variable_instance_get(id, _varname);

		if (!is_method(_varinst))
			variable_instance_set(source_object, _varname, _varinst);
	}

	scr_debug_print("loaded\t " + string(i) + " variables");

	with (source_object) {
		scr_spritematch(other);
		speed = other.obj_info.speed;
		visible = other.obj_info.visible;
		gravity = other.obj_info.gravity;
		friction = other.obj_info.friction;
		image_speed = other.obj_info.image_speed;
		depth = other.obj_info.depth;
	}
}
