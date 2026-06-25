with (obj_mainchara) {
	if (y > 2300) {
		if (sliding)
			depth += 460;

		with (obj_caterpillarchara) {
			if (sliding[target + 2])
				depth += 460;
		}
	}
}
