with (other) {
	if (!hit_check(other.id))
		exit;
}

if (auraalph > 0)
	exit;

shaketimer = 60;
shake = 5;
hspeed = 0;
vspeed = 0;

with (other)
	do_hbx_hit(-4, -1, 1.5 - ((0.5 * other.hp) / other.__max_hp));

with (obj_plat_bulletred) {
	if (variable_instance_exists(id, "rudebuster_clearable")) {
		with (obj_script_delayed) {
			if (target == other.id)
				instance_destroy();
		}

		with (obj_lerpvar) {
			if (target == other.id)
				instance_destroy();
		}

		damage = 0;
		friction = 0.4;
		image_blend = c_fuchsia;
		hspeed = clamp(hspeed * 2, -16, 16);
		scr_doom(self, 6);
		image_alpha *= 0.5;
		scr_lerpvar("image_alpha", image_alpha, 0, 6);
	}
}
