scr_platswap_init(self);
menu_is_open = false;

open_menu = function() {
	menu_is_open = true;

	with (obj_plat_game)
		paused = true;

	with (obj_darkcontroller)
		threebuffer = 2;

	with (obj_overworldc) {
		movenoise = 1;
		threebuffer = 2;
	}

	global.menuno = 0;
	global.interact = 5;
	image_index = 5;
	snd_play(snd_dooropen);

	with (obj_plat_player)
		act_buffer = true;

	with (obj_dialoguer_plat)
		instance_destroy();

	with (obj_radial_bwoosh_soft)
		instance_destroy();

	with (obj_ripples)
		instance_destroy();

	global.start_in_platmode = false;
	global.start_in_dashmode = 0;
};

image_speed = 0;
menu_name = stringsetloc("Menu", "obj_plat_wardrobe_slash_Create_0_gml_25_0");
menu_desc = stringsetloc("Look at and access your menu.", "obj_plat_wardrobe_slash_Create_0_gml_26_0");
kr_act = scr_configure_platmode_act(open_menu, "all", menu_name, menu_desc);
