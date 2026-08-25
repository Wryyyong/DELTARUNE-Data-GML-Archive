if (!init) {
	init = 1;

	with (obj_castlereflect_manager)
		add_reflection(other.doormarker);

	if (global.flag[1454] >= 70) {
		with (obj_doorAny) {
			if (doorEntrance == 3)
				doorFadeMusic = true;
		}
	}
}
