function scr_make_orange_message(arg0, arg1 = false, arg2 = -1) {
	if (!instance_exists(obj_orange_text))
		instance_create(0, 0, obj_orange_text);

	with (obj_orange_text) {
		mytext = arg0;
		can_exist_by_itself = arg1;
		lifetime = arg2;
	}
}
