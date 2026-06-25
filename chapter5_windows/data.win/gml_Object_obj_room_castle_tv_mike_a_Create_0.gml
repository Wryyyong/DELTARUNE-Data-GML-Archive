con = 0;
customcon = 0;
blackall = scr_dark_marker(-10, -10, spr_pixel_white);
blackall.image_xscale = 999;
blackall.image_yscale = 999;
blackall.depth = 100;
blackall.image_blend = c_black;
blackall.visible = 1;
npc_animate = false;
npc_animate_target = -4;
sip_counter = 0;
snd_free_all();
global.currentsong[0] = snd_init("stealth.ogg");
global.currentsong[1] = mus_loop_ext(global.currentsong[0], 1, 1);
pippins_marker = scr_dark_marker(252, 190, spr_pippins_drink);

with (pippins_marker)
	scr_depth();

zapper_marker = scr_dark_marker(210, 276, spr_npc_zapper_talk);

with (zapper_marker) {
	scr_flip("x");
	scr_depth();
}

shadowguy_marker = scr_dark_marker(312, 253, spr_mike_m_yarn_play);

with (shadowguy_marker) {
	scr_depth();
	image_speed = 0.2;
}

sip = function() {
	c_snd_play(snd_straw_drink_long_annoying_short);
	c_var_instance(pippins_marker, "sprite_index", spr_pippins_drink);
	c_var_instance(pippins_marker, "image_index", 1);
	c_wait(16);
	c_var_instance(pippins_marker, "sprite_index", spr_pippins_drink_ow);
	c_speaker("no_name");
	c_msgsetloc(0, "* Ow/%", "obj_room_castle_tv_mike_a_slash_Create_0_gml_56_0");
	c_customfunc(function() {
		var d = d_make();
		d.side = 0;
		d.skippable = 0;

		with (obj_writer)
			skippable = 0;

		with (pippins_marker)
			scr_shakeobj();
	});
};
