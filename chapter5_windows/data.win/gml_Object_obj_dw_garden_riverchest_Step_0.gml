if (!init)
	init = 1;

with (obj_mainchara) {
	if (x >= 80 && (x + sprite_width) <= 560) {
		if ((image_index == 0 || image_index == 2) && (other.last_index % 2) != (image_index % 2)) {
			snd_play(snd_splash, 0.15, random_range(1.6, 1.8));
			scr_make_ripple(x + 18, bbox_bottom - 6, 44, 8875314, 120, 10, 8, 1999000, hspeed * 0.5, vspeed * 0.5, 0, 0, 2);
		}

		other.last_index = image_index;
	}
}

with (obj_caterpillarchara) {
	var li = other.last_index_su;

	if (name == "ralsei")
		li = other.last_index_ra;

	if (x >= 80 && (x + sprite_width) <= 560) {
		if ((image_index == 0 || image_index == 2) && (li % 2) != (image_index % 2)) {
			snd_play(snd_splash, 0.15, random_range(1.6, 1.8));
			scr_make_ripple(x + 18, bbox_bottom - 10, 34, 8875314, 100, 10, 6, 1999000, hspeed * 0.5, vspeed * 0.5, 0, 0, 2);
		}

		if (name == "ralsei")
			other.last_index_ra = image_index;
		else
			other.last_index_su = image_index;
	}
}
