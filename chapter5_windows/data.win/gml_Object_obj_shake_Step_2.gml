if (active == 0) {
	remx = camerax();
	remy = cameray();
	beenset = 1;
	shakesign = -shakesign;
	active = 1;
	cooldown = shakespeed;
}

if (cooldown <= 0) {
	if (permashake == 0) {
		if (shakex > 0)
			shakex -= 1;

		if (shakey > 0)
			shakey -= 1;
	}

	shakesign = -shakesign;
	cooldown = shakespeed;
}

if (active && global.flag[12] == 0) {
	var camx = 0;
	var camy = 0;

	if (i_ex(obj_mainchara) && obj_mainchara.cutscene == 0 && !i_ex(obj_cutscene_master)) {
		var roomw = room_width;
		var roomh = room_height;
		var vieww = view_wport[0];
		var viewh = view_hport[0];
		var krx = obj_mainchara.initwd / 2;
		var kry = obj_mainchara.initht / 2;

		with (obj_mainchara) {
			var nudger = instance_place(x, y, obj_camera_nudger);

			if (i_ex(nudger)) {
				if (nudger.lerpstrength != -4)
					nudgelerp = nudger.lerpstrength;

				var _yoff = -2;

				if (nudger.yamt > 0)
					_yoff = 2;

				var _xoff = -2;

				if (nudger.xamt > 0)
					_xoff = 2;

				nudgex = lerp(nudgex, nudger.xamt + _yoff, nudgelerp);
				nudgey = lerp(nudgey, nudger.yamt + _yoff, nudgelerp);
				nudgex = clamp(nudgex, abs(nudger.xamt) * -1, abs(nudger.xamt));
				nudgey = clamp(nudgey, abs(nudger.yamt) * -1, abs(nudger.yamt));
			} else {
				var _yoff = -2;

				if (nudgey < 0)
					_yoff = 2;

				var _xoff = -2;

				if (nudgex < 0)
					_xoff = 2;

				if (abs(0 - nudgex) > 1)
					nudgex = lerp(nudgex, 0 + _xoff, nudgelerp);
				else
					nudgex = 0;

				if (abs(0 - nudgey) > 1)
					nudgey = lerp(nudgey, 0 + _yoff, nudgelerp);
				else
					nudgey = 0;
			}

			camx = clamp((x - floor((vieww / 2) - krx)) + nudgex, 0, roomw - vieww);
			camy = clamp((y - floor((viewh / 2) - kry)) + nudgey, 0, roomh - viewh);
			var clamper = instance_place(x, y, obj_camera_clamper);

			if (i_ex(clamper)) {
				var lclamp = 0;
				var rclamp = roomw - vieww;
				var uclamp = 0;
				var dclamp = roomh - viewh;

				if (clamper.xmin != -4)
					lclamp = clamper.xmin;

				if (clamper.xmax != -4)
					rclamp = clamper.xmax;

				if (clamper.ymin != -4)
					uclamp = clamper.ymin;

				if (clamper.ymax != -4)
					dclamp = clamper.ymax;

				camx = clamp(camx, lclamp, rclamp);
				camy = clamp(camy, uclamp, dclamp);
			}
		}
	} else {
		camx = remx;
		camy = remy;
	}

	camerax_set(camx + (shakex * shakesign));
	cameray_set(camy + (shakey * shakesign));
}

cooldown--;

if (shakex == 0 && shakey == 0)
	instance_destroy();
