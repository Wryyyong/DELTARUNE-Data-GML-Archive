if (con == 0) {
	timer++;
	var a = lerp(5, 1, timer / 10);
	var b = lerp(5, 1, timer / 10);
	image_xscale = lerp(0, a, timer / 10);
	image_yscale = lerp(0, b, timer / 10);

	if (timer == 10 || fastspawn) {
		con = 1;
		timer = 10;

		if (fastspawn) {
			image_xscale = 1;
			image_yscale = 1;
		}
	}
}

if (con == 1) {
	timer++;

	if (timer >= 30 && timer <= 66) {
		con2++;

		if (con2 == 1)
			image_blend = c_red;

		if (con2 == 4)
			image_blend = c_white;

		if (con2 == 5)
			con2 = 0;

		if (timer == 66)
			image_blend = c_white;
	}

	if (timer == 50) {
		inst = instance_create_depth(x, y, obj_heart.depth + 1, obj_pine_tree_telegraph);
		inst.x1 = x - 18;

		if (inst.x1 < (obj_growtangle.x - 71))
			inst.x1 = obj_growtangle.x - 71;

		inst.x2 = x + 16;

		if (inst.x2 > (obj_growtangle.x + 71))
			inst.x2 = obj_growtangle.x + 71;

		inst.y1 = y - 8;
		inst.y2 = y - 151;

		if (inst.x1 < (obj_growtangle.x - bbox_left))
			inst.x1 = obj_growtangle.x - bbox_left;

		if (inst.x2 > (obj_growtangle.x + bbox_right))
			inst.x2 = obj_growtangle.x + bbox_right;
	}

	if (timer == 70) {
		timer = 0;
		con = 2;
		active = 1;
		image_blend = c_white;
		sprite_index = spr_terracota_pine_full;
		image_xscale = 0;
		image_yscale = 0;
		snd_stop(snd_queen_punched_lower);
		snd_play(snd_queen_punched_lower);
		scr_shakescreen();
	}
}

if (con == 2) {
	timer++;

	if (timer == 1) {
		image_xscale = 0.5;
		image_yscale = 0.4;
	}

	if (timer == 2) {
		image_xscale = 0.8;
		image_yscale = 0.8;
	}

	if (timer == 3) {
		image_xscale = 1;
		image_yscale = 1.2;
	}

	if (timer == 4) {
		image_xscale = 0.8;
		image_yscale = 1;
	}

	if (timer == 5) {
		image_xscale = 0.8;
		image_yscale = 1;
	}

	if (timer == 1) {
		repeat (4) {
			inst = instance_create(x - 20, y - 20 - random(150), obj_terracotta_pine_needle);
			inst.dir = -1;
			inst.speed = 3 + random(2);
			inst.direction = 140 - irandom(40);
		}

		repeat (4) {
			inst = instance_create(x + 20, y - 20 - random(150), obj_terracotta_pine_needle);
			inst.dir = 1;
			inst.speed = 3 + random(2);
			inst.direction = 40 + irandom(40);
		}
	}

	if (timer > 14) {
		active = 0;
		image_alpha -= 0.2;

		if (image_alpha < 0)
			instance_destroy();
	}
}
