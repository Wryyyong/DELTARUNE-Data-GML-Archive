if (menu_is_open && global.interact != 5) {
	with (obj_plat_game)
		paused = 0;

	image_index = 0;
	menu_is_open = false;
	snd_play(snd_doorclose);
}
