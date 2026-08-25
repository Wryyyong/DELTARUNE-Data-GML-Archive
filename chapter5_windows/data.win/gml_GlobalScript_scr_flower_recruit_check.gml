function scr_flower_recruit_init() {
}

function scr_flower_is_recruited(arg0) {
	return scr_flag_get(arg0) == 1;
}

function scr_flower_is_recruited_all() {
	var id_list = scr_flower_get_recruit_id_list();
	var recruited_list = scr_flower_get_recruited_list();
	return array_length(recruited_list) >= array_length(id_list);
}

function scr_flower_get_recruited_list() {
	var id_list = scr_flower_get_recruit_id_list();
	var list = [];

	for (var i = 0; i < array_length(id_list); i++) {
		if (scr_flag_get(id_list[i]) == 0)
			continue;

		list[array_length(list)] = id_list[i];
	}

	return list;
}

function scr_flower_get_recruit_id_list() {
	return [1810, 1811, 1812, 1813, 1814, 1815, 1816];
}
