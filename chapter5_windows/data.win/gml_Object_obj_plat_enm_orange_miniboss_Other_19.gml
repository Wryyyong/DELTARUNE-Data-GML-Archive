var lastdir = direction;
var _hspeed = lengthdir_x(stored_speed, direction) * 2;
var _vspeed = lengthdir_y(stored_speed, direction) * 2;
var newdir = direction;
var cx = camerax();
var cy = cameray();
var cw = camerawidth();
var ch = cameraheight();
var padh = -20;
var padv = -20;
var hcheck = (x + _hspeed) < (cx - padh) || (x + _hspeed) > (cx + cw + padh);
var vcheck = (y + _vspeed) < (cy - padv) || (y + _vspeed) > ((cy + ch) - 120);
var got_hit = false;

if (hcheck && !vcheck) {
	newdir = 180 - newdir;
	x += lengthdir_x(stored_speed, newdir);
	y += lengthdir_y(stored_speed, newdir);
	got_hit = true;

	with (obj_plat_camera)
		shakex = 6;
} else if (vcheck && !hcheck) {
	newdir = -1 * newdir;
	x += lengthdir_x(stored_speed, newdir);
	y += lengthdir_y(stored_speed, newdir);
	got_hit = true;

	with (obj_plat_camera)
		shakey = 6;
} else if (hcheck && vcheck) {
	newdir = 180 - newdir;
	newdir = -1 * newdir;
	x += lengthdir_x(stored_speed, newdir);
	y += lengthdir_y(stored_speed, newdir);
	got_hit = true;

	with (obj_plat_camera) {
		shakex = 6;
		shakey = 6;
	}
}

if (got_hit) {
	shake = 4;
	snd_stop(snd_jump);
	snd_stop(snd_whack_absurdlyloud);
	snd_play(snd_jump, 0.4, 1.3);
	snd_play(snd_whack_absurdlyloud, 0.1, 1.3);

	repeat (4) {
		with (instance_create(x, y, obj_animation)) {
			sprite_index = spr_plat_impact_splash;
			direction = lastdir + 180 + random_range(45, -45);
			speed = random_range(3, 12);
			friction = 0.8;
			image_speed = 0.6;
			image_angle = direction;
			image_blend = c_orange;
		}
	}

	var no_explode = false;

	with (obj_plat_enm_orange_miniboss) {
		if (con != 150)
			no_explode = true;
	}

	if (!no_explode) {
		hit = 1;
		hp = 0;
		mus_fade(global.currentsong[1], 1);
		snd_free(global.currentsong[0]);
		instance_destroy();
	}
}

direction = newdir;
