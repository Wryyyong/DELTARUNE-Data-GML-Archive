if (con == 10) {
	global.interact = 1;
	var trig = true;

	with (obj_caterpillarchara) {
		if (!init)
			trig = false;
	}

	if (trig) {
		con = 10.1;
		var alreadyplaying = false;

		with (obj_astream) {
			var found = string_pos("cowboy", songname);

			if (found)
				alreadyplaying = true;
		}

		if (!alreadyplaying) {
			with (obj_astream) {
				snd_volume(global.currentsong[1], 0, 30);
				scr_doom(id, 30);
			}

			delay_function(function() {
				global.currentsong[0] = snd_init("meeting_flower_cowboy.ogg");
				global.currentsong[1] = mus_loop(global.currentsong[0]);
			}, 30);
		}
	}
}

if (!unhappyinit) {
	with (obj_caterpillarchara) {
		if (init) {
			if (name == "susie")
				scr_set_facing_sprites("susieunhappy");
			else
				scr_set_facing_sprites("ralseiunhappy");

			other.unhappyinit = 1;
		}
	}
}
