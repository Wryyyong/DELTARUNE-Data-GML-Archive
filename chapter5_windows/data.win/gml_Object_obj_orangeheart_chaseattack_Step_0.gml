enum UnknownEnum {
	Value_0,
	Value_1
}

if (state == UnknownEnum.Value_0) {
	var controller = 743;

	if (controller.hitstop <= 0) {
		siner++;

		if (bbox_right > (obj_orangeheart.bbox_left + 5)) {
			if (global.inv) {
				myspeed = 10;
			} else {
				with (obj_orangeheart)
					hurt(other.id);

				myspeed = 0;
			}
		}
	}

	topspeed = max(myspeed, topspeed);
	chase_y = scr_approach(chase_y, obj_orangeheart.y + 10, abs(chase_y - (obj_orangeheart.y + 10)) * 0.25);
}

if (state == UnknownEnum.Value_1) {
	if (i_ex(blast_target)) {
		chase_y = scr_approach(chase_y, blast_target.y, abs(chase_y - blast_target.y) * 0.35);
		x = scr_approach(x, camerax() + 160, abs(x - (camerax() + 120)) * 0.35);
	}

	if (blast_radius && abs(chase_y - (obj_orangeheart.y + 10)) < (blast_radius * 0.5)) {
		with (obj_orangeheart)
			hurt(other.id);
	}

	blast_timer++;

	if (blast_timer == 25) {
		snd_play(snd_scytheburst);
		blast_radius = 30;

		with (blast_target) {
			timer = 0;
			dir = choose(1, -1);
			randir = irandom(360);
			visible = false;
			scr_script_repeat(function() {
				for (var a = 0; a < 2; a++) {
					with (instance_create(x + 64, y, obj_orangeheart_bullet)) {
						timer = 0;
						depth -= 100;
						speed = 10 + irandom(6);
						scr_lerpvar("speed", speed, 3, 16 + irandom(8));
						mydir = other.dir;
						x_accel = 16;
						sprite_index = spr_enemy_blue_bullet_petal;
						image_xscale = 3;
						image_yscale = 3;
						direction = (other.timer * 45) + other.randir + (a * 180);
						other.timer++;
						image_angle = direction;
						scr_script_repeat(function() {
							timer++;
							x += x_accel;
							x_accel -= 0.375;
							direction += (mydir * 2);
							image_angle = direction;

							if (timer >= 120)
								instance_destroy();
						}, 160, 1);
					}
				}

				if (timer >= 8)
					instance_destroy();
			}, 20, 1);
		}
	}

	if (blast_timer == 26)
		blast_radius = 40;

	if (blast_timer == 27)
		scr_lerpvar("blast_radius", 40, 0, 8, 1, "out");

	if (blast_timer == 35) {
		x = camerax() - 20;
		visible = true;
		myspeed = mymaxspeed;
		state = UnknownEnum.Value_0;
		blast_timer = 0;
	}
}
