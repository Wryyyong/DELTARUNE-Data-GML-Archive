if (!init) {
	init = 1;

	with (obj_shortcut_door)
		scr_platswap_init(self, true);

	with (obj_plat_pinatabell)
		on_hit = other.left_bell_hit;

	if (instance_exists(obj_flower_spawner) && instance_exists(obj_mainchara) && obj_mainchara.doorcooldown > 0) {
		with (obj_plat_pinatabell)
			broken = true;
	}
}

if (instance_exists(obj_plat_player)) {
	with (obj_shortcut_door) {
		with (weirdlight)
			image_alpha = 0;
	}
}
