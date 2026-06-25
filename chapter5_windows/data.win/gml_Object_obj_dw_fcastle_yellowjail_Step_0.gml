if (!init) {
	init = 1;

	if (instance_exists(npc_kaw)) {
		with (obj_castlereflect_manager) {
			add_reflection(other.npc_kaw.marker);
			add_reflection(other.npc_shi_l.marker);
			add_sprite_offset(292, -6, 0);
			add_sprite_offset(8344, 14, 0);
		}
	}

	if (global.flag[1454] >= 100) {
		with (instance_create(0, 0, obj_camera_clamper)) {
			image_xscale = 25;
			image_yscale = 20;
			xmax = 200;
		}

		with (obj_doorAny) {
			if (doorEntrance == 2) {
				doorEntrance = 9;
				x -= 440;
			}
		}
	}
}
