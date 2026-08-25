if (mytarget == "kris") {
	var target = 1200;

	with (obj_actor) {
		if (name == "kris")
			target = id;
	}

	depth = target.depth - 1;
	x = target.x + 30;
	y = target.y + 20;

	if ((target.image_index % 2) == 0)
		y -= 2;
}
