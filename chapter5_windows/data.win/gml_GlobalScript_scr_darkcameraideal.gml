function scr_darkcameraideal() {
	with (obj_mainchara) {
		var __camera = {
			x: camerax(),
			y: cameray()
		};
		var roomw = room_width;
		var roomh = room_height;
		var vieww = view_wport[0];
		var viewh = view_hport[0];
		var krx = initwd / 2;
		var kry = initht / 2;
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
		}

		var camx = clamp((x - floor((vieww / 2) - krx)) + nudgex, 0, roomw - vieww);
		var camy = clamp((y - floor((viewh / 2) - kry)) + nudgey, 0, roomh - viewh);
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

		__camera.x = camx;
		__camera.y = camy;
		return __camera;
	}
}
