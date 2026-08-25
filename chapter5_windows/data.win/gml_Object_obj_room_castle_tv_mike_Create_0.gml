con = -1;
customcon = 0;

with (obj_caterpillarchara) {
	fun = 1;
	freeze = 1;
	visible = 0;
}

door_timer = 0;
secret_door = 0;
npc_animate = false;
npc_animate_target = -4;

create_npcs = function() {
	_mike_s_npc = scr_dark_marker(100, 187, spr_mike_s_talk);

	with (_mike_s_npc)
		scr_depth();

	var mike_s_readable = instance_create(_mike_s_npc.x + 20, _mike_s_npc.y + 50, obj_readable_room1);

	with (mike_s_readable) {
		extflag = "mike_s";
		image_xscale = 4;
		image_yscale = 1;
	}

	var mike_s_collider = instance_create(_mike_s_npc.x + 18, _mike_s_npc.y + 53, obj_solidblockDark);

	with (mike_s_collider) {
		image_xscale = 2;
		image_yscale = 1;
	}

	_mike_m_npc = scr_dark_marker(251, 158, spr_mike_m);

	with (_mike_m_npc) {
		scr_depth();
		image_speed = 0.2;
	}

	var mike_m_readable = instance_create(_mike_m_npc.x + 30, _mike_m_npc.y + 30, obj_readable_room1);

	with (mike_m_readable) {
		extflag = "mike_m";
		image_xscale = 3;
		image_yscale = 3;
	}

	var mike_m_collider = instance_create(_mike_m_npc.x + 10, _mike_m_npc.y + 82, obj_solidblockDark);

	with (mike_m_collider) {
		image_xscale = 2.5;
		image_yscale = 1;
	}

	_mike_l_npc = scr_dark_marker(394, 125, spr_mike_l_talk);

	with (_mike_l_npc)
		scr_depth();

	var mike_l_readable = instance_create(_mike_l_npc.x + 30, _mike_l_npc.y + 30, obj_readable_room1);

	with (mike_l_readable) {
		extflag = "mike_l";
		image_xscale = 2.6;
		image_yscale = 6;
	}

	var mike_l_collider = instance_create(_mike_l_npc.x + 14, _mike_l_npc.y + 51, obj_solidblockDark);

	with (mike_l_collider) {
		image_xscale = 2;
		image_yscale = 2.6;
	}

	if (scr_flag_get(1222) > 0) {
		var tenna_statue = scr_dark_marker(525, 89, spr_ch3_gachapon_prize_goldstatue_64);

		with (tenna_statue)
			scr_depth();

		var tenna_readable = instance_create(tenna_statue.x, tenna_statue.y + 40, obj_readable_room1);

		with (tenna_readable) {
			extflag = "mike_tenna";
			image_xscale = 3;
			image_yscale = 4;
		}

		var tenna_collider = instance_create(tenna_statue.x, tenna_statue.y + 51, obj_solidblockDark);

		with (tenna_collider) {
			image_xscale = 1.5;
			image_yscale = 2;
		}
	}
};

if (scr_flag_get(1771) == 1) {
	var a_event = instance_create(0, 0, obj_room_castle_tv_mike_a);
} else if (scr_flag_get(1771) == 2) {
	var b_event = instance_create(0, 0, obj_room_castle_tv_mike_b);
} else {
	instance_create(0, 0, obj_musicer_darkcastle);
	create_npcs();
}

show_convo = function(arg0, arg1) {
	npc_animate = false;
	npc_animate_target = -4;

	switch (arg0) {
		case "mike_s":
			con = 10;
			break;

		case "mike_m":
			con = 20;
			break;

		case "mike_l":
			con = 30;
			break;

		case "mike_tenna":
			con = 40;

			if (arg1 >= 1)
				con = 45;

			break;
	}
};
