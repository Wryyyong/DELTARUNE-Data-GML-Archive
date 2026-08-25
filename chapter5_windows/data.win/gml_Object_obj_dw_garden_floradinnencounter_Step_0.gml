if (!init) {
	init = 1;

	with (obj_waterable_trigger) {
		if (extflag == "water_blocker")
			on_water = other.water_floradinn_blocker;

		if (extflag == "water_left")
			on_water = other.water_floradinn_left;

		if (extflag == "water_right")
			on_water = other.water_floradinn_right;
	}

	with (obj_blocktree_bg)
		leaf_dir = 1;

	if (global.flag[1363] == 0) {
		with (obj_wateringcan_pedestal)
			instance_destroy();
	}

	if (scr_flag_get(1410) == 0) {
		with (obj_camera_clamper) {
			if (extflag == "post_intro")
				y = -9999;
		}

		with (obj_doorAny) {
			if (doorEntrance == 2)
				x = 0 - sprite_width;
		}

		with (obj_solidblocksized_alt)
			x = 0 - sprite_width;

		doing_the_intro = true;
	}

	if (scr_flag_get(1410) == 0) {
		var krmarker = scr_heromarker("kr", "first");
		var diffx = krmarker[0] - obj_mainchara.x;
		var diffy = krmarker[1] - obj_mainchara.y;
		obj_mainchara.x += diffx;
		obj_mainchara.y += diffy;

		with (obj_caterpillarchara) {
			x += diffx;
			y += diffy;

			for (i = 0; i < 75; i += 1) {
				remx[i] = parent.x;
				remy[i] = parent.y;
				facing[i] = facing[0];
				sliding[i] = 0;
				special[i] = 0;
			}
		}
	}
}

if (blockercon == 0 && global.interact == 0) {
	var cam = scr_getcam();

	if (cam.x > startpoint) {
		show_debug_message_concat(cam.x, "|", startpoint);
		blockercon = 2;
		makeBlocker();
	}
}

if (encountercon == 0 && scr_trigcheck("floradinn")) {
	encountercon = 0.1;
	npc_floradinn_bush.marker.image_speed = 0.2;
} else if (encountercon > 0 && encountercon < 1) {
	encountercon += 0.1;
} else if (encountercon == 1) {
	encountercon = 2;
	npc_floradinn_marker = instance_create(npc_floradinn_bush.marker.x + 12, npc_floradinn_bush.marker.y, obj_marker);
	npc_floradinn_enemy = instance_create(npc_floradinn_bush.marker.x + 12, npc_floradinn_bush.marker.y, obj_floradinn_overworld);
	npc_floradinn_enemy.alerttype = -1;
	npc_floradinn_enemy.pacetype = -1;
	npc_floradinn_enemy.encounterflag = encounterflag;

	with (npc_floradinn_bush) {
		scr_doom(marker, 16);
		scr_doom(self, 16);
	}

	with (npc_floradinn_marker) {
		scr_lerpvar("y", y, y + 180, 35, 3, "out");
		scr_doom(self, 35);
	}

	snd_play(snd_wing);
	var _leaf_spawner = instance_create(npc_floradinn_enemy.x + 28, npc_floradinn_enemy.y, obj_leaf_confetti);
	var _bush = npc_floradinn_enemy;

	with (_leaf_spawner)
		scr_spritematch(_bush);

	_leaf_spawner.y += 60;
	_leaf_spawner.direction = 270;
	_leaf_spawner.spread = 170;
	_leaf_spawner.count = 9;
	_leaf_spawner.visible = false;
	_leaf_spawner.strength = 0.6;
	_leaf_spawner.depth = _bush.depth + 10;
}

if (instance_exists(npc_floradinn_marker) && instance_exists(npc_floradinn_enemy)) {
	if (npc_floradinn_enemy.encountered)
		instance_destroy(npc_floradinn_marker);
	else
		npc_floradinn_enemy.y = npc_floradinn_marker.y;
} else if (instance_exists(npc_floradinn_enemy)) {
	if (npc_floradinn_enemy.alerttype == -1)
		npc_floradinn_enemy.alerttype = 0;

	npc_floradinn_enemy.pacetype = 1;
}

if (doing_the_intro && camerax() > 2160) {
	doing_the_intro = false;

	with (obj_camera_clamper) {
		if (extflag == "post_intro")
			y = ystart;
	}

	with (obj_doorAny) {
		if (doorEntrance == 2)
			x = xstart;
	}

	with (obj_solidblocksized_alt)
		x = xstart;

	with (obj_blocktree_bg)
		instance_change(obj_blocktree_pink_bg, true);
}

if (waiting_exit && instance_exists(obj_testoverworldenemy))
	waiting_exit = false;

if (waiting_exit && !d_ex()) {
	global.interact = 0;
	waiting_exit = 0;
}

with (flNPC) {
	if (myinteract == 3) {
		global.interact = 1;

		if (watered) {
			scr_speaker("no_name");
			msgsetloc(0, "* Huh^1. I no longer recognize myself in this shape./", "obj_dw_garden_floradinnencounter_slash_Step_0_gml_142_0");
			msgnextloc("* No more empathy for me~ee!/%", "obj_dw_garden_floradinnencounter_slash_Step_0_gml_143_0");
		} else {
			scr_speaker("no_name");
			msgsetloc(0, "* W-wow..^1. it's^1, it's such an ideal shape.../", "obj_dw_garden_floradinnencounter_slash_Step_0_gml_146_0");
			msgnextloc("* I can't help but block the way looking at it.../%", "obj_dw_garden_floradinnencounter_slash_Step_0_gml_147_0");

			if (talked) {
				scr_speaker("no_name");
				msgsetloc(0, "* It's so ideal.../", "obj_dw_garden_floradinnencounter_slash_Step_0_gml_152_0");
				msgnextloc("* It's perfectly the same shape as me.../%", "obj_dw_garden_floradinnencounter_slash_Step_0_gml_153_0");
			}
		}

		d_make();
		myinteract = 999;
		talked++;
	}

	if (myinteract > 3 && d_ex()) {
		var trig = 0;

		if (!i_ex(obj_writer))
			trig = 1;

		with (obj_writer) {
			if (halt) {
				trig = 1;
				other.marker.image_index = 0;
			}
		}

		if (!trig)
			marker.image_index += 0.25;
	}

	if (myinteract == 999 && !d_ex()) {
		myinteract = 0;
		marker.image_index = 0;
		global.interact = 0;
	}
}

with (npc_floradinn_bush_left) {
	with (marker)
		other.depth = depth;
}

with (npc_floradinn_bush_right) {
	with (marker)
		other.depth = depth;
}

with (flNPC) {
	with (marker)
		other.depth = depth;
}
