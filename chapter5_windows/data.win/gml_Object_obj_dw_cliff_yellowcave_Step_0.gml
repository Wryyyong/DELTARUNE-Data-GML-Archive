if (!init) {
	init = 1;

	if (global.plot > 400) {
		with (npc_yellow)
			visible = 0;
	} else {
		with (npc_floradinn)
			visible = 0;
	}
}

if (global.flag[20] == 1) {
	yellowframe = 1;
	npc_floradinn.x = npc_floradinn.xstart + choose(-2, 0, 2);
	npc_floradinn.y = npc_floradinn.ystart + choose(-2, 0, 2);
}

if (global.flag[20] == 2)
	yellowframe = 2;

if (global.flag[20] == 3)
	yellowframe = 3;

if (global.flag[20] == 4)
	yellowframe = 0;

if (!i_ex(obj_dialoguer)) {
	yellowframe = 0;
	last_tail_message = -1;
	global.flag[20] = 0;
}

npc_yellow.image_index = yellowframe;
