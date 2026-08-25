if (attachhat) {
	with (yellowhat) {
		var kr = -4;

		with (obj_mainchara)
			kr = id;

		with (obj_actor) {
			if (name == "kris")
				kr = id;
		}

		if (instance_exists(kr)) {
			var yoff = 0;

			if (round(kr.image_index) == 1 || round(kr.image_index) == 3)
				yoff = 2;

			setxy(kr.x - 6, (kr.y + yoff) - 10);
			depth = kr.depth - 1;
		}
	}
}

if (shihatinit == false) {
	shihatinit = true;
	var make = true;

	with (obj_markerAny) {
		if (image_index == 22) {
			if (scr_flag_get_ext(1762, 2, 2) == 1) {
				if (point_distance(x, y, obj_mainchara.x, obj_mainchara.y) < 10)
					make = false;
			}
		}
	}

	if (make)
		makeshihat();
}
