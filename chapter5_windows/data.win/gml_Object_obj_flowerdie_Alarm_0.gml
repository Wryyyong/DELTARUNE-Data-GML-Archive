if (instance_exists(particle_system)) {
	if (regroup_target != -4) {
		if (regroup_target == id) {
			var arrlen = array_length(particle_system.particle_data);

			for (var i = 0; i < arrlen; i++) {
				with (particle_system.particle_data[i]) {
					custom_data.redirecting = true;
					custom_data.startx = x;
					custom_data.starty = y;
					custom_data.gx = other.gx;
					custom_data.gy = other.gy;
				}
			}
		} else {
			var arrlen = array_length(particle_system.particle_data);

			for (var i = 0; i < arrlen; i++) {
				with (particle_system.particle_data[i]) {
					custom_data.redirecting = true;
					custom_data.startx = x;
					custom_data.starty = y;
					custom_data.gx = other.regroup_target.x;
					custom_data.gy = other.regroup_target.y;
				}
			}
		}
	}
}

instance_destroy();
