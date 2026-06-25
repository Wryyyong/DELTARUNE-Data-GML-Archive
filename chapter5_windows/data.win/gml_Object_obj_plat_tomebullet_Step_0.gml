if (!init) {
	init = true;
	mystring = chr(65 + mystring);
	textmarker.mystring = mystring;
	textmarkerback.mystring = mystring;
}

if (!global.pause_plat) {
	timer++;
	drawtimer++;

	if (con == 0) {
		originposx = x;
		originposy = y;

		if (fadein == 0) {
			targetalpha = ease_out_quad(min(1, timer / 20), 0, 1, 1);

			if (targetalpha == 1)
				fadein = 1;
		}

		if (timer >= 30)
			damage = 30;
	} else if (con == 1) {
		if (timer > 20) {
			var t = timer - 20;

			if (timer == 21 && i_ex(obj_plat_player)) {
				snd_play(snd_heavyswing);
				targetposx = x + ((obj_plat_player.x - x) * 1.1);
				targetposy = y + ((obj_plat_player.y - y) * 1.1);
			}

			x = lerp(originposx, targetposx, 0.5 - (0.5 * cos(degtorad(t * 8))));
			y = lerp(originposy, targetposy, 0.5 - (0.5 * cos(degtorad(t * 8))));

			if (t >= 45) {
				con = 0;
				timer = 0;
			}
		} else {
			x = originposx;
			y = originposy;
		}
	} else {
		var t = timer - 20;

		if (timer == 21 && i_ex(obj_plat_player)) {
			snd_play(snd_heavyswing);
			direction = point_direction(x, y, obj_plat_player.x, obj_plat_player.y);
			speed = 5;
		}

		if (speed > 0)
			speed += 0.5;

		if (!scr_onscreen_tolerance(self, 50) || place_meeting(x, y, obj_plat_block))
			instance_destroy();
	}
}

if (damage > 0)
	image_alpha = scr_approach(image_alpha, targetalpha, 0.05);
else
	image_alpha = scr_approach(image_alpha, targetalpha * 0.5, 0.05);

with (textmarker)
	alpha = other.image_alpha;

with (textmarkerback)
	alpha = other.image_alpha;
