if (fallmode == 2) {
	if (name != "") {
		if (!instance_exists(obj_mainchara))
			instance_create(x, y, obj_mainchara);

		obj_mainchara.x = x;
		obj_mainchara.y = y;

		with (obj_mainchara)
			scr_depth_alt();

		camera_set_view_target(view_camera[0], 1198);
	} else if (instance_exists(obj_mainchara)) {
		var caterpillar = instance_create(x, y, obj_caterpillarchara);
		caterpillar.name = name;

		with (caterpillar) {
			initialize();
			caterpillar.x = x;
			caterpillar.y = y;

			if (name == "ralsei")
				global.cinstance[1] = id;
			else
				global.cinstance[0] = id;

			var _t = target;

			for (var i = 0; i <= _t; i += 1) {
				remx[i] = lerp_ease_out(parent.x, x, i / _t, 3);
				remy[i] = lerp_ease_out(parent.y, y, i / _t, 3);
				facing[i] = global.facing;
				sliding[i] = 0;
			}

			x = remx[target] - halign;
			y = remy[target] - valign;
			scr_depth_alt();
		}
	} else {
		if (obj_platswap.mode == 1 || instance_exists(obj_caterpillarchara)) {
			instance_destroy();
			exit;
		}

		alarm[0] = 1;
		exit;
	}

	instance_destroy();
}
