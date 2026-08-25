con = -1;
customcon = 0;
_page_list = [stringsetloc("* (Your dad and Noelle's dad winning the strength tester.)/", "obj_room_krishallway_slash_Create_0_gml_7_0"), stringsetloc("* (You and your brother eating candy apples together.)/", "obj_room_krishallway_slash_Create_0_gml_8_0"), stringsetloc("* (You^1, Dess^1, your brother^1, and Noelle performing on stage.)/", "obj_room_krishallway_slash_Create_0_gml_9_0"), stringsetloc("* (Your mom going hyper mode and Noelle's mom looking annoyed.)/", "obj_room_krishallway_slash_Create_0_gml_10_0"), stringsetloc("* (Dess and your brother^1, with matching rocker face paint.)/", "obj_room_krishallway_slash_Create_0_gml_11_0"), stringsetloc("* (Dess^1, your brother^1, and your dads doing some kind of square dance.)/", "obj_room_krishallway_slash_Create_0_gml_12_0"), stringsetloc("* (Your mom going hyper mode in the teacup ride.)/", "obj_room_krishallway_slash_Create_0_gml_13_0"), stringsetloc("* (Your mom and your dad nuzzling noses as king and queen.)/", "obj_room_krishallway_slash_Create_0_gml_14_0"), stringsetloc("* (You and your brother doing a cool point at the camera.)/", "obj_room_krishallway_slash_Create_0_gml_15_0")];
_read_pages = [];

show_convo = function(arg0) {
	if (scr_sideb_active())
		arg0 = "hallway_weird";

	switch (arg0) {
		case "hallway_tor":
			con = 10;
			break;

		case "hallway_mirror":
			con = 20;
			break;

		case "hallway_drawer":
			con = 30;

			if (scr_flag_get(1443) > 0)
				con = 35;

			break;

		case "hallway_cactus":
			con = 40;
			break;

		case "hallway_books":
			con = 50;
			break;

		case "hallway_weird":
			con = 60;
			break;
	}
};

get_random_page_text = function() {
	randomise();
	var random_index = irandom(array_length(_page_list) - 1);
	var random_text = _page_list[random_index];
	var adjusted_list = [];

	for (var i = 0; i < array_length(_page_list); i++) {
		if (i == random_index)
			_read_pages[array_length(_read_pages)] = _page_list[i];
		else
			adjusted_list[array_length(adjusted_list)] = _page_list[i];
	}

	_page_list = adjusted_list;

	if (array_length(_page_list) <= 0) {
		_page_list = _read_pages;
		_read_pages = [];
	}

	return random_text;
};
