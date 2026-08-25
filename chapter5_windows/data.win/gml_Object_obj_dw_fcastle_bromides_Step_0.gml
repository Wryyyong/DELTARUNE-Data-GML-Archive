scr_populatechars();

if (!init) {
	init = 1;

	with (obj_castlereflect_manager) {
		add_reflection(other.moa.marker);
		add_reflection(other.nerd.marker);
		add_reflection(other.yuka.marker);
		add_reflection(other.moa.canvas);
		add_reflection(other.nerd.canvas);
		add_reflection(other.yuka.canvas);
		add_sprite_offset(7580, -2, 0);
		add_sprite_offset(1714, -2, 0);
		add_sprite_offset(1676, -2, 0);
		add_sprite_offset(5201, -30, 0);
		add_sprite_offset(7161, -30, 0);
		add_sprite_offset(4159, -2, 0);
		add_sprite_offset(7540, -2, 0);
		substitute_sprite(7540, 6380);
		substitute_sprite(4159, 8341);
		substitute_sprite(7161, 4228);
		substitute_sprite(5201, 878);
		substitute_sprite(1676, 8392);
		substitute_sprite(7580, 2876);
		substitute_sprite(1714, 1730);
	}

	if (!scr_keyitemcheck(33)) {
		npc_sparkle = scr_makenpc_fromasset(findsprite(spr_tinysparkle_x, "NPCs"));
		npc_sparkle.issolid = false;
		scr_setnpclogic(npc_sparkle, {
			animspeed: 0.2,
			alwaysanimate: true
		}, function(arg0) {
			if (scr_keyitemcheck(33))
				return -4;

			scr_speaker("no_name");
			msgsetloc(0, "* (You found something incredible on the ground.)/", "obj_dw_fcastle_bromides_slash_Step_0_gml_15_0");
			msgnextloc("* (It was added to your KEY ITEMS.)/%", "obj_dw_fcastle_bromides_slash_Step_0_gml_16_0");
			scr_msgno_func(1, function() {
				with (npc_sparkle)
					x -= 9999;

				scr_keyitemget(33);
				snd_play(snd_item);
			});
		});
	}
}

event_user(1);
