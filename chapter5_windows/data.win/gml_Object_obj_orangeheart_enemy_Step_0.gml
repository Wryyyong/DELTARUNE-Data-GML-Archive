if (attacktype == 0) {
	timer++;

	if (timer >= 90) {
		timer = 0;
		var cnt = 12;

		for (var i = 0; i < cnt; i++) {
			var xloc = x + 20;
			var yloc = y + 60;

			with (instance_create(xloc, yloc, obj_orangeheart_wall)) {
				hsp = random_range(18, 28);
				fakehgrav = -0.2;
				image_yscale = 14;
				vsp = random_range(-4, 4);
				inboundsonly = true;
			}
		}
	}
}
