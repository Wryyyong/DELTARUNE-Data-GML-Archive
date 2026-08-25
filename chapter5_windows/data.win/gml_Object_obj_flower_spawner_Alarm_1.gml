if (!silent) {
	with (scr_vfx_above(1237)) {
		image_speed = 2;
		die_animend = 1;
	}
}

for (var i = 0; i <= flowers; i++) {
	if (instance_exists(flower[i]))
		instance_destroy(flower[i]);
}

if (activation_type == 0) {
	if (!instance_exists(obj_id)) {
		obj_id = instance_create_depth(x, obj_spwnY, -5000, obj_index, _memory);
		obj_id.extflag = extflag;
		obj_id.__spawner = self;

		with (obj_id) {
			var _sign = sign(other.image_xscale);
			x_home = x;
			y_home = y;
			image_xscale = 0.25 * _sign;
			image_yscale = 0.25;
			image_angle = other.image_angle;

			if (!other.nolerp) {
				scr_lerpvar("image_xscale", image_xscale, abs(other.targetscale) * _sign, 8, 3, "out");
				scr_lerpvar("image_yscale", image_yscale, abs(other.targetscale), 8, 3, "out");
			}
		}
	}
}
