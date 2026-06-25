if (!init) {
	init = true;

	with (obj_castlereflect_manager) {
		add_reflection(other.id);
		substitute_sprite(other.sprite_index, 569);
		add_sprite_offset(other.sprite_index, 0, -36);
	}

	with (mytrig) {
		x = other.x;
		y = other.y;
	}
}

var ys = array_get(scr_platswap_yscale(), 0);

if (ys > 0.5)
	scr_depth(self, 6000);
else
	scr_depth(self, -108);

if (con == 0) {
	if (global.interact == 0) {
		var trig = false;

		with (mytrig) {
			if (myinteract == 3)
				trig = true;
		}

		if (trig) {
			ctimer = 0;
			btimer = 0;

			with (obj_shadowplatformController) {
				camreset = false;
				camfocus = true;
				targeted = other.bitmask_index;
				using = targeted;
			}

			mytrig.myinteract = 0;
			global.interact = 1;
			con = 1;
			snd_play(snd_noise);
			global.facing = 2;
		}
	}
}

if (con == 1 && obj_shadowplatformController.resetcon == 0) {
	var pressed = false;

	if (left_h())
		lbuff++;
	else
		lbuff = 0;

	if (right_h())
		rbuff++;
	else
		rbuff = 0;

	if (up_h())
		ubuff++;
	else
		ubuff = 0;

	if (down_h())
		dbuff++;
	else
		dbuff = 0;

	if (left_h() && right_h()) {
		lbuff = 0;
		rbuff = 0;
	}

	if (up_h() && down_h()) {
		dbuff = 0;
		ubuff = 0;
	}

	var xplus = 0;
	var yplus = 0;

	if (((ubuff - 1) % mrate) == 0 || ((dbuff - 1) % mrate) == 0) {
		yplus = dbuff - ubuff;

		if (rbuff > 0)
			rbuff = max(ubuff, dbuff);

		if (lbuff > 0)
			lbuff = max(ubuff, dbuff);
	}

	if (((rbuff - 1) % mrate) == 0 || ((lbuff - 1) % mrate) == 0)
		xplus = rbuff - lbuff;

	if (abs(xplus) > 0 || abs(yplus) > 0) {
		snd_stop(snd_menumove);
		snd_play(snd_menumove, 1, 1.5);
	}

	with (obj_shadowplatformController) {
		var shapeobj = shape[other.bitmask_index];
		var xx = shapeobj.x;
		var yy = shapeobj.y;
		shapeobj.x += sign(xplus);
		shapeobj.y += sign(yplus);
		shapeobj.x = clamp(shapeobj.x, -hbuff, obj_shadowplatformController.gridwidth + hbuff);
		shapeobj.y = clamp(shapeobj.y, -vbuff, obj_shadowplatformController.gridheight + vbuff);
		var idx = other.bitmask_index;

		with (obj_shadowplatformController)
			camfocus = true;
	}

	if (button1_p()) {
		bitmask_index = (bitmask_index + 1) % array_length(platforms);
		snd_play(snd_menumove);

		with (obj_shadowplatformController) {
			targeted = other.bitmask_index;
			using = other.bitmask_index;
		}
	}

	if (button2_h())
		btimer++;
	else
		btimer = 0;

	if (btimer >= bmax)
		letGo(true);

	if (button3_h())
		ctimer++;
	else
		ctimer = 0;

	if (ctimer >= cmax)
		reset_all(true);
}
