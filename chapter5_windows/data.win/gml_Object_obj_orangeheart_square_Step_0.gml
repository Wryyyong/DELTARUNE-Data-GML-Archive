if (!i_ex(obj_debug_orangeheartcontroller))
	instance_destroy();

if (x < (camerax() - 160))
	instance_destroy();

y += (sin((global.time + individuality) * 0.075) * 0.5);

if (timer_active && does_knives)
	timer++;

if (timer == 5) {
}

if (booster) {
	with (obj_orangeheart) {
		var controller = 745;

		if ((x + 10) > (other.x + other.bbox.x2)) {
			other.booster = false;
			other.splash_y = y + 10;

			if (chargecon == 1)
				snd_stop(loop_sound);

			if (chargecon == 3) {
				controller.fakecamxspeedadditional = -24;
				snd_play(snd_explosion_firework, 1, 1.5);
				other.splash_index = 0;
			} else {
				controller.fakecamxspeedadditional = -16;
				snd_play(snd_explosion_firework_bc, 1, 1.35);
				other.splash_index = 1;
			}

			chargetype = 1;
			dashstate = 2;
			dashing = 1;
			chargecon = 4;
			dashtimer = 0;
			chargetimer = 1;
		}
	}
}

if (stopper) {
	with (obj_orangeheart) {
		var controller = 745;

		if ((x + 20) > (other.x + other.bbox.x1)) {
			other.stopper = false;
			other.splash_index_in = 1;
			other.splash_y = y + 10;
			other.timer_active = true;

			if (chargecon == 4) {
				controller.fakecamxspeedadditional = 0;
				chargecon = 3;
			}
		}
	}
}
