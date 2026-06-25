if (!init) {
	scr_addtosunshadows(475);
	init = 1;
}

with (obj_plat_player) {
	if (place_meeting(x, y, obj_plat_checkpoint))
		other.con = -1;

	if (y > (room_height + 200))
		y = room_height + 200;
}

if (scr_trigcheck_ext("disable_control", 910)) {
	if (obj_plat_player.dashing)
		obj_plat_player.can_jump = false;
}

if (scr_trigcheck_ext("enable_control", 910))
	obj_plat_player.can_jump = true;

with (npc_leafling) {
	if (!global.pause_plat)
		timer++;

	y = ystart + (sin(timer / 25) * 14);
	petalstorm.y = y + 40;
	petalstorm.depth = depth + 20;
	image_xscale = -2 * cos(degtorad(spintimer));

	if (con == 1) {
		spintimer = (spintimer * 0.9) - 1;

		if (spintimer <= 0) {
			con = 0;
			spintimer = 0;
		}
	}

	if (spintimer < 300) {
		if (place_meeting(x, y, obj_plat_hbx)) {
			con = 1;
			snd_play(snd_pirouette, 0.7);
			spintimer = 1080;
		}
	}

	if (instance_exists(bubble)) {
		bubble.tx = x + 30;
		bubble.ty = y;
	}

	if (i_ex(obj_plat_player)) {
		if (bubble == -4) {
			if (obj_plat_player.x > (x - 80)) {
				bubble = scr_messagebubble(stringsetloc("You only need to jump.#Trust the wind.", "obj_dw_cliff_dash_runner_slash_Step_0_gml_69_0"), x + 140, y - 50, self, -2);
				bubble.dropColor = merge_color(c_lime, c_black, 0.25);
				bubble.textbubbleColor = merge_color(c_lime, c_white, 0.75);
			}
		}
	}
}

if (!made_tempsave && global.plot < 320 && scr_trigcheck_ext("tempsave", 910)) {
	made_tempsave = true;
	scr_tempsave();
}
