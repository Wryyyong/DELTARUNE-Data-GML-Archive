enum e__VW {
	XView,
	YView,
	WView,
	HView,
	Angle,
	HBorder,
	VBorder,
	HSpeed,
	VSpeed,
	Object,
	Visible,
	XPort,
	YPort,
	WPort,
	HPort,
	Camera,
	SurfaceID
}

var target = 1164;

if (!i_ex(target))
	exit;

targetx = target.x + (target.sprite_width / 2);
targety = target.y + (target.sprite_height / 2);

if (introcon == 0 && scr_trigcheck_ext("starwalker", 1164))
	introcon = 1;

if (introcon == 1) {
	introtimer += 1;
	x = lerp(x, (camerax() + camerawidth()) - 60, 0.08);
	y = lerp(y, cameray() + (0.5 * cameraheight()), 0.08);

	if (introtimer == 30)
		introcon = 3;
}

if (introcon == 3) {
	x = lerp(x, (camerax() + camerawidth()) - 60, 0.08);
	y = lerp(y, (cameray() + (0.5 * cameraheight()) + (flyoffset_y * 0.25 * cameraheight())) - 40, 0.08);
	attacktimer++;

	if (attacktimer == 20)
		attackcon = 1;

	if (attacktimer >= 40 && attackcon <= 1) {
		snd_play(snd_crow);
		attackcon = 2;
		shot = 1;
		var count = 3;
		var offsets = [-3, -2, -1, 0, 1, 2, 3];

		for (i = 0; i < count; i += 1) {
			starbullet[i] = instance_create(x + (17 * xmake), y + 42, obj_overworldbulletparent);
			configure_bullet(starbullet[i], i, target, count);
			var chosen_offset = floor(random(array_length(offsets)));
			var off = offsets[chosen_offset];
			array_delete(offsets, chosen_offset, 1);

			with (starbullet[i]) {
				y += 10;
				scr_lerpvar("y", y, y + (40 * off), 30, 3, "out");
			}
		}
	}

	if (attacktimer >= 65) {
		var fleeing = false;

		if (place_meeting(x, y, obj_solidenemy))
			fleeing = true;

		attackvolley = 5;
		siner = 0;
		wing_index = 0;
		attackcon = 0;
		attacktimer = 15;

		if (fleeing) {
			scr_lerpvar("y", y, y - 300, 30, -1, "in");
			scr_doom(self, 30);
			attacktimer = -99;
		}
	}
}

if (beatcon == 1) {
	if (target.object_index == obj_mainchara) {
		with (target)
			battlemode = 0;
	}

	if (global.interact == 0) {
		global.interact = 1;
		beattimer = 0;
		beatcon = 2;
	}
}

if (beatcon == 2) {
	beattimer += 1;

	if (dead.x >= (__view_get(e__VW.XView, 0) + __view_get(e__VW.WView, 0)) && global.interact != 0) {
		with (dead)
			instance_destroy();

		global.interact = 0;
		beatcon = 3;
		instance_destroy();
	}
}
