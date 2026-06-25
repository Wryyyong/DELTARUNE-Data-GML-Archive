if (con == 0) {
	timer++;
	var a = lerp(5, 1, timer / 10);
	var b = lerp(5, 1, timer / 10);
	image_xscale = lerp(0, a, timer / 10);
	image_yscale = lerp(0, b, timer / 10);

	if (timer == 10 || fastspawn) {
		timer = 10;
		con = 1;

		if (fastspawn) {
			image_xscale = 1;
			image_yscale = 1;
			timer = 28;
		}
	}
}

if (con == 1) {
	timer++;

	if (timer == 29)
		image_blend = c_red;

	if (timer == 31)
		image_blend = c_white;

	if (timer == 33)
		image_blend = c_red;

	if (timer == 35)
		image_blend = c_white;

	if (timer == 40) {
		timer = 0;
		con = 2;
		active = 1;
		sprite_index = spr_terracota_leaf_full2;
	}
}

if (con == 2) {
	if (acc < 2)
		acc += 0.04;

	y -= acc;
	timer++;

	if (timer == 18)
		sprite_index = spr_terracota_leaf_full2;

	if (timer == 40) {
		timer = 0;
		instance_create_depth(x, y + 10, depth - 1, obj_terracota_leaf_bullet2);
		sprite_index = spr_terracota_leaf_full;
		snd_stop(snd_wing);
		snd_play(snd_wing);
	}

	timer2++;

	if (timer2 > 120) {
		image_alpha -= 0.1;

		if (image_alpha < 0)
			instance_destroy();
	}

	if (x > obj_heart.x && hspeed > -1)
		hspeed -= 0.04;

	if (x < obj_heart.x && hspeed < 1)
		hspeed += 0.04;
}
