if (!init) {
	init = true;

	with (obj_plat_combatstarter)
		on_beaten = other.on_combat_beaten;

	if (scr_trigcheck("zenlooker_remove")) {
		with (npc_zenlooker) {
			with (marker)
				instance_destroy();

			instance_destroy();
		}
	}
}
