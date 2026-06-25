if (con == 0) {
	timer++;
	var a = lerp(5, 1, timer / 10);
	var b = lerp(5, 1, timer / 10);
	image_xscale = lerp(0, a, timer / 10);
	image_yscale = lerp(0, b, timer / 10);

	if (timer == 10 || fastspawn) {
		timer = 30;
		con = 1;

		if (fastspawn) {
			image_xscale = 1;
			image_yscale = 1;
		}
	}
}

if (con == 1) {
	timer++;

	if (timer == 49)
		image_blend = c_red;

	if (timer == 51)
		image_blend = c_white;

	if (timer == 53)
		image_blend = c_red;

	if (timer == 55)
		image_blend = c_white;

	if (timer == 70) {
		timer = 0;
		con = 2;
		active = 1;
		sprite_index = spr_terracota_flower_sprout2;
		y -= 13;
		speed = 2;
		direction = 90;
		timermax = 11 + irandom(24);
	}
}

if (con == 2) {
	timer++;
	siner++;

	if (image_xscale < 2)
		image_xscale += 0.04;

	if (image_yscale < 2)
		image_yscale += 0.04;

	if (timer == timermax) {
		friction = 0.06;
		timer = 0;
		con = 3;
	}
}

if (con == 3) {
	timer++;
	siner++;

	if (timer == 9)
		image_blend = c_red;

	if (timer == 11)
		image_blend = c_white;

	if (timer == 13)
		image_blend = c_red;

	if (timer == 15)
		image_blend = c_white;

	if (timer == 28) {
		fx = instance_create(x, y, obj_animation);
		fx.sprite_index = spr_explosive_shockwave;
		fx.image_speed = 0.5;
		snd_stop(snd_bomb);
		snd_play(snd_bomb);
	}

	if (timer == 30) {
		timer = 0;
		con = 4;
		var _angle = 18;

		repeat (5) {
			inst = instance_create_depth(x + lengthdir_x(12, _angle), y + lengthdir_y(12, _angle), depth, obj_terracota_split_flower_bullet);
			inst.direction = _angle;
			inst.speed = 2;
			_angle += 72;
		}

		instance_destroy();
	}
}

if (con >= 2)
	image_angle = sin(siner * 0.1) * 20;
