if (!init) {
	init = 1;

	with (obj_castlereflect_manager)
		add_reflection(other.doormarker);

	if (global.flag[1455] < 70)
		scr_tempsave();

	if (global.flag[1455] >= 70) {
		with (obj_doorAny) {
			if (doorEntrance == 2)
				doorFadeMusic = true;
		}
	}
}
