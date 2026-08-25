if (!init) {
	init = 1;

	if (global.flag[1454] == 100) {
		with (obj_solidblocksized_alt)
			instance_destroy();

		if (obj_mainchara.x < 600) {
			cover_alpha = 0;
			con = 1;
		}
	}

	if (global.flag[1454] >= 40) {
		var gm = scr_genmarker("savepoint");
		instance_create(gm.x, gm.y, obj_savepoint);
	}

	with (obj_castlereflect_manager) {
		add_reflection(other.npc_floradinn.marker);

		if (instance_exists(other.npc_sheary_l)) {
			add_reflection(other.npc_sheary_l.marker);
			add_reflection(other.npc_sheary_r.marker);
		}
	}
}

timer++;

if (con == 1 && scr_trigcheck("murmur")) {
	if (snd_murmur != -4)
		snd_volume(snd_murmur, 0.5, 30);

	con = 0;
	scr_lerpvar("cover_alpha", cover_alpha, 0.5, 30);
} else if (con == 0 && scr_trigcheck("nomurmur")) {
	if (snd_murmur != -4)
		snd_volume(snd_murmur, 0, 30);

	con = 1;
	scr_lerpvar("cover_alpha", cover_alpha, 0, 30);
}

if (global.flag[1454] > lastplot) {
	npc_floradinn.marker.image_xscale *= 1.25;
	npc_floradinn.x -= 30;
	npc_floradinn.talked = false;
	var gm = scr_genmarker("savepoint");
	instance_create(gm.x, gm.y, obj_savepoint);

	with (npc_sheary_l)
		talked = false;

	with (npc_sheary_r)
		talked = false;
}

lastplot = global.flag[1454];
