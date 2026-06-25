resetpuppetvals = function() {
	movecon = 0;
	animinit = 0;
	animcon = 0;
	shakex = 0;
	shakey = 0;
	shakexreduct = 1;
	shakeyreduct = 1;
	puppetmovement = 0;
	animinit = 0;
	preset = -1;

	with (puppet) {
		x = 0;
		y = 0;
		targx = 0;
		targy = 0;
		xlerp = 0.25;
		ylerp = 0.25;
		w = 240;
		h = 240;
		image_xscale = 1;
		image_yscale = 1;
		surfxscale = 1;
		surfyscale = 1;
		targxscale = 1;
		xscalelerp = 0.25;
		targyscale = 1;
		yscalelerp = 0.25;
		angle = 0;
		targangle = 0;
		anglelerp = 0.25;
	}
};

if (!sinerfreeze)
	siner++;

if (puppetmovement == 1) {
	puppet.x = 4 + (sin(siner) * 6);
	puppet.y = lerp(puppet.y, puppet.targy, 0.25);
}

if (puppetmovement == 2) {
	with (puppet) {
		x = lerp(x, targx, xlerp);
		y = lerp(y, targy, ylerp);
		image_xscale = lerp(image_xscale, targxscale, xscalelerp);
		image_yscale = lerp(image_yscale, targyscale, yscalelerp);
		angle = lerp(angle, targangle, anglelerp);
	}
}

if (puppetmovement == 3) {
	with (puppet) {
		x = lerp(x, targx + (sin(other.siner / 5) * 4), xlerp);
		y = lerp(y, targy, ylerp);
		image_xscale = lerp(image_xscale, targxscale, xscalelerp);
		image_yscale = lerp(image_yscale, targyscale, yscalelerp);
		angle = lerp(angle, targangle, anglelerp);
	}
}

if (puppetmovement == 4) {
	with (puppet) {
		x = lerp(x, targx, xlerp);
		y = lerp(y, targy, ylerp);
		image_xscale = lerp(image_xscale, targxscale, xscalelerp);
		image_yscale = lerp(image_yscale, targyscale, yscalelerp);
		angle = lerp(angle, targangle, anglelerp);
	}

	if ((siner % 8) == 0) {
		shakex = 4;
		shakexreduct = 1;
	}

	if (((siner + 4) % 6) == 0) {
		shakey = 1;
		shakexreduct = 1;
	}
}

if (puppetmovement == 5) {
	with (puppet) {
		x = lerp(x, targx, xlerp);
		y = lerp(y, targy - (sin(other.siner / 2) * 5), ylerp);
		image_xscale = lerp(image_xscale, targxscale + (sin(other.siner / 2) * 0.2), xscalelerp);
		image_yscale = lerp(image_yscale, targyscale + (sin(other.siner / 2) * 0.14), yscalelerp);
		angle = lerp(angle, targangle, anglelerp);
	}
}

if (puppetmovement == 40) {
	move40_timer++;

	if (move40_timer == 1) {
		puppet.targx = puppet.x;
		puppet.targy = puppet.y;
	}

	puppet.x = lerp_in_cubic(puppet.targx, puppet.targx + 120, clamp01(move40_timer / 90));
	puppet.y = lerp_in_cubic(puppet.targy, puppet.targy - 10, clamp01(move40_timer / 90));
}

if (preset == 0) {
	if (animinit == 0) {
		timer = 0;
		siner = 0;
		animcon = 0;
		head.sprite_index = spr_sp_head_neutral;
		head.visible = true;
		head.image_angle = 0;
		neck.sprite_index = spr_sp_neck;
		neck.visible = true;
		neck.image_angle = 0;
		eye.visible = false;
		mouth.visible = false;
		neck.x = 150;
		neck.y = 130;
		neck.image_angle = 0;
		head.x = neck.x + lengthdir_x(16, neck.image_angle);
		head.y = neck.y + lengthdir_y(0, neck.image_angle);
		animinit = 1;
	}
}

if (preset == 1) {
	if (animinit == 0) {
		timer = 0;
		siner = 0;
		animcon = 0;
		head.sprite_index = spr_sp_head_fierce;
		head.visible = true;
		head.image_angle = 0;
		neck.sprite_index = spr_sp_neck;
		neck.visible = true;
		neck.image_angle = 0;
		mouth.visible = true;
		mouth.sprite_index = spr_sp_jaw_fierce;
		mouth.image_angle = 0;
		eye.visible = false;
		neck.x = 150;
		neck.y = 130;
		neck.image_angle = 0;
		head.image_angle = 0;
		head.x = neck.x + 16;
		head.y = neck.y + 4;
		animinit = 1;
	}

	mouth.x = (neck.x - 4) + (sin(siner * 1.8) * 2);
	mouth.y = neck.y + 40 + (sin(siner * 1.4) * -2);
}

if (preset == 2) {
	if (!animinit) {
		timer = 0;
		siner = 0;
		animcon = 0;
		animinit = 1;
	}

	head.sprite_index = spr_sp_head_stiflelaugh;
	head.image_speed = 0.25;
	head.visible = true;
	head.image_angle = 0;
	neck.sprite_index = spr_sp_neck;
	neck.visible = true;
	neck.image_angle = -15;
	neck.x = 150;
	neck.y = 130;
	mouth.visible = false;
	head.x = neck.x + 16 + (sin(siner) * 2);
	head.y = neck.y + 0 + (cos(siner) * 2);
	eye.visible = true;
	eye.sprite_index = spr_sp_eye_stifle;
	eye.image_angle = 0;
	eye.x = (head.x - 62) + (sin(siner / 3) * 2);
	eye.y = (head.y - 8) + cos(siner / 2);
}

if (preset == 3) {
	if (animinit == 0) {
		timer = 0;
		siner = 0;
		animcon = 0;
		neck.sprite_index = spr_sp_neck;
		neck.visible = true;
		neck.image_angle = 0;
		neck.image_angle = 0;
		mouth.y = neck.y - 8;
		mouth.image_angle = -8;
	}

	neck.image_angle = -8;
	neck.x = 150;
	neck.y = 130;
	head.sprite_index = spr_sp_head_biglaugh;
	head.visible = true;
	head.image_angle = 0;
	mouth.visible = true;
	mouth.sprite_index = spr_sp_jaw_biglaugh;
	mouth.image_angle = lerp(mouth.image_angle, -8, 1/3);
	mouth.x = neck.x;
	var _my = neck.y + 20 + abs(sin(siner / 6) * 10);
	var _lr = 1/3;

	if (laughfast) {
		_my = (neck.y - 8) + 20 + abs(sin(siner / 3) * 30);
		_lr = 0.9;
	}

	mouth.y = lerp(mouth.y, _my, _lr);
	eye.visible = true;
	eye.sprite_index = spr_sp_eye_stifle;
	eye.image_angle = 0;
	eye.x = lerp(eye.x, head.x - 62, 1/3);
	eye.y = lerp(eye.y, head.y - 18, 1/3);
	head.image_angle = neck.image_angle;
	head.x = neck.x + 16;
	head.y = neck.y + 4;
	animinit = 1;
}

if (preset == 4) {
	if (animinit == 0) {
		timer = 0;
		siner = 0;
		animcon = 0;
		neck.sprite_index = spr_sp_neck;
		neck.visible = true;
		neck.image_angle = 0;
		neck.image_angle = 0;
		mouth.y = neck.y - 8;
		mouth.image_angle = -8;
	}

	neck.image_angle = -8;
	neck.x = 150;
	neck.y = 130;
	head.sprite_index = spr_sp_head_surprise;
	head.visible = true;
	head.image_angle = 0;
	head.x = lerp(head.x, (neck.x + 16) - 4, 1/3);
	head.y = lerp(head.y, neck.y + 4, 1/3);
	mouth.visible = true;
	mouth.sprite_index = spr_sp_jaw_surprise;
	mouth.image_angle = lerp(mouth.image_angle, 0, 1/3);
	mouth.x = (neck.x - 14) + (sin(siner) * 2);
	mouth.y = neck.y + 24;
	eye.visible = true;
	eye.sprite_index = spr_sp_eye_surprise;
	eye.image_angle = 0;
	eye.x = lerp(eye.x, head.x - 74, 1/3);
	eye.y = lerp(eye.y, head.y + 2, 1/3);
	animinit = 1;
}

if (preset == 5) {
	if (animinit == 0) {
		timer = 0;
		siner = 0;
		animcon = 0;
		neck.sprite_index = spr_sp_neck;
		neck.visible = true;
		neck.image_angle = 0;
		neck.image_angle = 0;
		mouth.y = neck.y - 8;
		mouth.image_angle = -8;
	}

	neck.image_angle = -8;
	neck.x = 150;
	neck.y = 130;
	head.sprite_index = spr_sp_head_shock;
	head.visible = true;
	head.image_angle = 0;
	head.x = lerp(head.x, (neck.x + 16) - 2, 1/3);
	head.y = lerp(head.y, neck.y + 4, 1/3);
	mouth.visible = true;
	mouth.sprite_index = spr_sp_jaw_shock;
	mouth.image_angle = lerp(mouth.image_angle, 0, 1/3);
	mouth.x = (neck.x - 16) + sin(siner);
	mouth.y = neck.y + 24 + cos(siner);
	eye.visible = true;
	eye.sprite_index = spr_sp_eye_shock;
	eye.image_angle = 0;
	eye.x = lerp(eye.x, head.x - 74, 1/3);
	eye.y = lerp(eye.y, head.y + 2, 1/3);
	animinit = 1;
}

if (preset == 6) {
	if (animinit == 0) {
		timer = 0;
		siner = 0;
		animcon = 0;
		neck.sprite_index = spr_sp_neck;
		neck.visible = true;
		neck.image_angle = 0;
		neck.image_angle = 0;
		mouth.y = neck.y - 8;
		mouth.image_angle = -8;
	}

	neck.image_angle = -8;
	neck.x = 150;
	neck.y = 130;
	head.sprite_index = spr_sp_head_slightlysad;
	head.visible = true;
	head.image_angle = 0;
	head.x = lerp(head.x, (neck.x + 16) - 2, 1/3);
	head.y = lerp(head.y, neck.y + 4, 1/3);
	mouth.visible = false;
	eye.visible = true;
	eye.sprite_index = spr_sp_eye_pouting;
	eye.image_angle = 0;
	eye.x = lerp(eye.x, (head.x - 76) + sin(siner / 4), 1/3);
	eye.y = lerp(eye.y, (head.y - 7) + (cos(siner / 4) * 0.75), 1/3);
	animinit = 1;
}

if (preset == 7) {
	if (animinit == 0) {
		timer = 0;
		siner = 0;
		animcon = 0;
		neck.sprite_index = spr_sp_neck;
		neck.visible = true;
		neck.image_angle = 0;
		neck.image_angle = 0;
		mouth.y = neck.y - 8;
		mouth.image_angle = -8;
	}

	neck.image_angle = -8;
	neck.x = 150;
	neck.y = 130;
	head.sprite_index = spr_sp_head_shock_mad;
	head.visible = true;
	head.image_angle = 0;
	head.x = lerp(head.x, (neck.x + 16) - 2, 1/3);
	head.y = lerp(head.y, neck.y + 4, 1/3);
	mouth.visible = true;
	mouth.sprite_index = spr_sp_jaw_shock;
	mouth.image_angle = lerp(mouth.image_angle, 0, 1/3);
	mouth.x = (neck.x - 16) + sin(siner);
	mouth.y = neck.y + 24 + cos(siner);
	eye.visible = true;
	eye.sprite_index = spr_sp_eye_shock;
	eye.image_angle = 0;
	eye.x = lerp(eye.x, head.x - 74, 1/3);
	eye.y = lerp(eye.y, head.y + 2, 1/3);
	animinit = 1;
}

if (preset == 8) {
	if (animinit == 0) {
		timer = 0;
		siner = 0;
		animcon = 0;
		neck.sprite_index = spr_sp_neck;
		neck.visible = true;
		neck.image_angle = 0;
		neck.image_angle = 0;
		mouth.y = neck.y - 8;
		mouth.image_angle = -8;
	}

	neck.image_angle = -8;
	neck.x = 150;
	neck.y = 130;
	head.sprite_index = spr_sp_head_pouting;
	head.visible = true;
	head.image_angle = 0;
	head.x = lerp(head.x, (neck.x + 16) - 2, 1/3);
	head.y = lerp(head.y, neck.y + 4, 1/3);
	mouth.visible = false;
	eye.visible = true;
	eye.sprite_index = spr_sp_eye_pouting;
	eye.image_angle = 0;
	eye.x = lerp(eye.x, head.x - 60, 1/3);
	eye.y = lerp(eye.y, head.y - 6, 1/3);
	animinit = 1;
}

if (preset == 8.1) {
	if (animinit == 0) {
		timer = 0;
		siner = 0;
		animcon = 0;
		neck.sprite_index = spr_sp_neck;
		neck.visible = true;
		neck.image_angle = 0;
		neck.image_angle = 0;
		mouth.y = neck.y - 8;
		mouth.image_angle = -8;
	}

	neck.image_angle = -8;
	neck.x = 150;
	neck.y = 130;
	head.sprite_index = spr_sp_head_pouting;
	head.visible = true;
	head.image_angle = 0;
	head.x = lerp(head.x, (neck.x + 16) - 2, 1/3);
	head.y = lerp(head.y, neck.y + 4, 1/3);
	mouth.visible = false;
	eye.visible = true;
	eye.sprite_index = spr_sp_eye_pouting;
	eye.image_angle = 0;
	eye.x = lerp(eye.x, head.x - 60 - 24, 1/3);
	eye.y = lerp(eye.y, head.y - 6, 1/3);
	animinit = 1;
}

if (preset == 9) {
	if (animinit == 0) {
		timer = 0;
		siner = 0;
		animcon = 0;
		neck.sprite_index = spr_sp_neck;
		neck.visible = true;
		neck.image_angle = 0;
		neck.image_angle = 0;
		mouth.y = neck.y - 8;
		mouth.image_angle = -8;
	}

	neck.image_angle = -8;
	neck.x = 150;
	neck.y = 130;
	head.sprite_index = spr_sp_head_annoyed;
	head.visible = true;
	head.image_angle = 0;
	head.x = lerp(head.x, (neck.x + 16) - 2, 1/3);
	head.y = lerp(head.y, neck.y + 4, 1/3);
	mouth.visible = false;
	eye.visible = true;
	eye.sprite_index = spr_sp_eye_pouting;
	eye.image_angle = 0;
	eye.x = lerp(eye.x, head.x - 60, 1/3);
	eye.y = lerp(eye.y, head.y - 6, 1/3);
	animinit = 1;
}

if (preset == 10) {
	if (animinit == 0) {
		timer = 0;
		siner = 0;
		animcon = 0;
		neck.sprite_index = spr_sp_neck;
		neck.visible = true;
		neck.image_angle = 0;
		neck.image_angle = 0;
		mouth.y = neck.y - 8;
		mouth.image_angle = -8;
	}

	neck.image_angle = -8;
	neck.x = 150;
	neck.y = 130;
	head.sprite_index = spr_sp_head_tear;
	head.visible = true;
	head.image_angle = 0;
	head.x = lerp(head.x, (neck.x + 16) - 2, 1/3);
	head.y = lerp(head.y, neck.y + 4, 1/3);
	mouth.visible = false;
	eye.visible = false;
	animinit = 1;
}

if (preset == 11) {
	if (animinit == 0) {
		timer = 0;
		siner = 0;
		animcon = 0;
		neck.sprite_index = spr_sp_neck_proud;
		neck.visible = true;
		neck.image_angle = 0;
		neck.image_angle = 0;
		mouth.y = neck.y - 8;
		mouth.image_angle = -8;
	}

	neck.image_angle = -8;
	neck.x = 150;
	neck.y = 130;
	head.sprite_index = spr_sp_head_proud;
	head.visible = true;
	head.image_angle = 0;
	head.x = lerp(head.x, ((neck.x + 16) - 2) + 10 + 9, 0.9);
	head.y = lerp(head.y, neck.y - 36 - 20, 0.9);
	mouth.visible = false;
	eye.visible = false;
	animinit = 1;
}

if (preset == 12) {
	if (animinit == 0) {
		timer = 0;
		siner = 0;
		animcon = 0;
		neck.sprite_index = spr_sp_neck;
		neck.visible = true;
		neck.image_angle = 0;
		neck.image_angle = 0;
		mouth.y = neck.y - 8;
		mouth.image_angle = -8;
		eye.targx = head.x - 74;
		eye.targy = head.y - 6;
	}

	neck.image_angle = -8;
	neck.x = 150;
	neck.y = 130;
	head.sprite_index = spr_sp_head_looking;
	head.visible = true;
	head.image_angle = 0;
	head.x = lerp(head.x, (neck.x + 16) - 2, 1/3);
	head.y = lerp(head.y, neck.y + 4, 1/3);
	mouth.visible = false;
	eye.visible = true;
	eye.sprite_index = spr_sp_eye_looking;
	eye.image_angle = 0;
	eye.x = lerp(eye.x, eye.targx, 1/3);
	eye.y = lerp(eye.y, eye.targy, 1/3);
	animinit = 1;
}

if (preset == 13) {
	if (animinit == 0) {
		timer = 0;
		siner = 0;
		animcon = 0;
		neck.sprite_index = spr_sp_neck;
		neck.visible = true;
		neck.image_angle = 0;
		neck.image_angle = 0;
		mouth.y = neck.y - 8;
		mouth.image_angle = -8;
		eye.targx = head.x - 74;
		eye.targy = head.y - 6;
	}

	if ((siner % 60) == 0) {
		eye.targx = head.x - random_range(60, 80);
		eye.targy = head.y - random_range(-2, 12);
	}

	neck.image_angle = -8;
	neck.x = 150;
	neck.y = 130;
	head.sprite_index = spr_sp_head_looking;
	head.visible = true;
	head.image_angle = 0;
	head.x = lerp(head.x, (neck.x + 16) - 2, 1/3);
	head.y = lerp(head.y, neck.y + 4, 1/3);
	mouth.visible = false;
	eye.visible = true;
	eye.sprite_index = spr_sp_eye_looking;
	eye.image_angle = 0;
	eye.x = lerp(eye.x, eye.targx, 1/3);
	eye.y = lerp(eye.y, eye.targy, 1/3);
	animinit = 1;
}

if (preset == 14) {
	if (animinit == 0) {
		timer = 0;
		siner = 0;
		animcon = 0;
		neck.sprite_index = spr_sp_neck;
		neck.visible = true;
		neck.image_angle = 0;
		neck.image_angle = 0;
		mouth.y = neck.y - 8;
		mouth.image_angle = -8;
	}

	var pt = [1, 2, 3];

	if ((siner % 4) == 0)
		shakex = pt[round((abs(sin(siner / 5)) * 1.5) + 0.5)];

	neck.image_angle = -8;
	neck.x = 150 + (sin(siner / 3) * 2);
	neck.y = 130 + (cos(siner / 3) * 2);
	head.sprite_index = spr_sp_head_biglaugh;
	head.visible = true;
	head.image_angle = 0;
	mouth.visible = true;
	mouth.sprite_index = spr_sp_jaw_biglaugh;
	mouth.image_angle = lerp(mouth.image_angle, -8, 1/3);
	mouth.x = neck.x;
	mouth.y = lerp(mouth.y, neck.y + 20 + abs(sin(siner / 3) * 32), 0.8);
	eye.visible = true;
	eye.sprite_index = spr_sp_eye_stifle;
	eye.image_angle = 0;
	eye.x = lerp(eye.x, head.x - 62, 1/3);
	eye.y = lerp(eye.y, head.y - 18, 1/3);
	head.image_angle = neck.image_angle;
	head.x = neck.x + 16 + (cos(siner / 3) * 2);
	head.y = neck.y + 4 + (sin(siner / 3) * 2) + 4;
	animinit = 1;
}

if (shaketype == 1) {
	if ((siner % 12) == 0)
		shakex = 6;
}

for (var i = 0; i < 4; i++) {
	with (parts[i])
		image_index += image_speed;
}

if (global.pause_plat)
	exit;

var target = 910;

if (!instance_exists(obj_plat_player))
	target = 1198;

if (!instance_exists(target))
	exit;

if (follow_mode == 1) {
	var cx = camerax();
	var cy = cameray();

	if (x < (cx + 60))
		x = scr_approach(x, cx + 60, 10);

	if (x > (cx + 580))
		x = scr_approach(x, cx + 580, 10);

	if (abs(x - target.x) < 180) {
		if (target.x < (cx + 300))
			target_side = 1;
		else if (target.x > (cx + 340))
			target_side = -1;
	}

	if (target_side == -1)
		x = scr_approach(x, cx + 60, 10);
	else if (target_side == 1)
		x = scr_approach(x, cx + 580, 10);

	y = lerp(y, cy + 360, 0.7);

	if (x < (target.x - 100))
		image_xscale = abs(image_xscale);

	if (x > (target.x + 100))
		image_xscale = -abs(image_xscale);
} else if (follow_mode == 2) {
	var _check = false;

	if (instance_exists(obj_plat_player))
		_check = scr_trigcheck_ext(extflag, 910);

	if (!_check)
		_check = scr_trigcheck(extflag);

	if (_check)
		image_alpha = scr_approach(image_alpha, 1, 0.1);
	else
		image_alpha = scr_approach(image_alpha, 0, 0.1);
}
