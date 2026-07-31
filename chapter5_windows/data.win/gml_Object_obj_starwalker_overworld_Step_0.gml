var target = 912;
var overworld = false;

if (scr_platmode_paused())
	exit;

var stopped = 0;

with (obj_mainchara_dash)
	stopped = hitstop > 0;

if (stopped) {
	difficulty_capped = clamp(attackvolley + 5, 10, difficulty_capped);

	if (mazemode)
		volleymax = max(12, min(attackvolley + 5, volleymax));
	else
		volleymax = max(20, min(attackvolley + 5, volleymax));

	exit;
}

if (instance_exists(obj_mainchara_dash)) {
	overworld = true;
	target = 1662;
}

if (instance_exists(obj_mainchara)) {
	overworld = true;
	target = 1200;

	if (loc_check == 0) {
		if (starwalker_sideswap) {
			if (target.x >= (room_width / 2))
				x = room_width - xstart;
		}

		loc_check = 1;
	}

	for (var i = 5; i > 0; i -= 1) {
		char_xcheck[i] = char_xcheck[i - 1];
		char_ycheck[i] = char_ycheck[i - 1];
	}

	char_xcheck[0] = target.x;
	char_ycheck[0] = target.y;
	xcheck_average = ((target.x - char_xcheck[1]) + (target.x - char_xcheck[2]) + (target.x - char_xcheck[3])) / 3;

	if (xcheck_average >= 2 && x >= target.x)
		xcheck_average = 0;

	if (xcheck_average <= -2 && x <= target.x)
		xcheck_average = 0;

	ycheck_average = ((target.y - char_ycheck[1]) + (target.y - char_ycheck[2]) + (target.y - char_ycheck[3])) / 3;
}

if (!i_ex(target))
	exit;

targetx = target.x + (target.sprite_width / 2);
targety = (target.y + (target.sprite_height / 2)) - 260;

if (introcon == 1.1) {
	beatcon = -1;
	x = camerax() + (0.9 * camerawidth());
	introtimer += 1;

	if (introtimer == 1) {
		scr_addtosunshadows(id, draw_starwalker);
		attackcon = -1;
		watery = y;
		snd_play(snd_wing);
		var li = ds_list_create();
		instance_place_list(x, y + 60, 662, li, false);

		for (var i = 0; i < ds_list_size(li); i++) {
			with (ds_list_find_value(li, i)) {
				var dist = random_range(80, 120);
				var splash = instance_create_depth(x + 20, y + random_range(-30, 30), depth - 6000, obj_marker_fancy);

				with (splash) {
					sprite_index = spr_dw_cliffs_tallgrass_stalk;
					image_speed = 0;
					image_xscale = random_range(1, 3);
					image_yscale = random_range(1, 3);
					direction = -(obj_mainchara_dash.speed * random_range(-1, 1.8));
					speed = random_range(5, 12);
					gravity = 0.1;
					vspeed -= random_range(5, 12);
					image_angle = direction;
					var doom = random_range(30, 90);
					scr_doom(self, doom);
					scr_lerpvar("image_alpha", 1 + random_range(0, 3), 0, doom);

					step_func = function() {
						image_angle = direction;
					};
				}

				sprite_index = spr_dw_cliffs_tallgrass_cut;
				was_cut = true;
			}
		}

		ds_list_destroy(li);
		scr_lerpvar("y", y, y - 160, 25, -1, "out");
		scr_delay_var("attackcon", 0, 27);
		attacktimer = 25;
		introcon = 3;
		introtimer = 0;
		beatcon = 0;
	}
}

if (introcon == 2.1) {
	beatcon = -1;
	x = camerax() + (0.9 * camerawidth());
	introtimer += 1;

	if (introtimer < 25 && (introtimer % 2) == 0) {
		var lrp = introtimer / 25;
		watery = y;
		snd_play(snd_splash, 0.5 + (lrp * 0.5), 1 + (lrp * 0.6));

		repeat (5) {
			with (instance_create(x, y, obj_marker)) {
				vspeed = random_range(-8, -12) - (lrp * 3);
				hspeed = random_range(-3, 3) + 18;
				loop = true;
				gravity = 0.5;
				image_blend = c_aqua;
				scr_darksize();
				sprite_index = spr_pxwhite;
				scr_doom(self, 30);
			}
		}
	}

	if (introtimer == 25) {
		snd_play(snd_explosion_firework);

		repeat (12) {
			with (instance_create(x, y, obj_marker)) {
				vspeed = random_range(-12, -17);
				hspeed = random_range(-5, 5) + 18;
				loop = true;
				gravity = 0.5;
				image_blend = c_aqua;
				scr_darksize();
				sprite_index = spr_pxwhite;
				scr_doom(self, 90);
			}
		}

		with (instance_create(x, y - 20, obj_animation)) {
			hspeed = obj_mainchara_dash.hspeed;
			loop = true;
			image_blend = c_aqua;
			scr_darksize();
			sprite_index = spr_splash;
			scr_doom(self, 90);
		}

		scr_lerpvar("y", y, y - 160, 25, -1, "out");
		scr_delay_var("attackcon", 0, 27);
		attacktimer = 32;
		introcon = 3;
		introtimer = 0;
		beatcon = 0;
	}
}

if (introcon == 3) {
	if (attackmode == 2 && beatcon == 0) {
		x = camerax() + (0.9 * camerawidth());
	} else if (beatcon == 0) {
		if (targetx < x) {
			if (x <= (targetx + 150))
				hspeed += 1;

			if (x >= (targetx + 250))
				hspeed -= 1;
		}

		if (targetx > x) {
			if (x >= (targetx - 150))
				hspeed -= 1;

			if (x <= (targetx - 250))
				hspeed += 1;
		}

		var wall = instance_place(x, y, obj_solidenemy);

		if (wall != -4) {
			hspeed += lengthdir_x(1.5, wall.image_angle);
			vspeed += lengthdir_y(1.5, wall.image_angle);
		}
	}
}

if (beatcon == 0) {
	if (attackcon >= 0) {
		if (target.object_index == obj_plat_player || target.object_index == obj_mainchara_dash || target.battlemode == 1)
			attacktimer += 1;
	}

	if (attackcon == 0) {
		wingtimer += 1;

		if (wingtimer >= 0) {
			snd_play(snd_wing);
			wingtimer = -16;
		}
	}

	if (attacktimer >= 42 && attackcon == 0) {
		wingtimer = 0;
		shakefactor = 6;
		attackcon = 1;

		if (shot == 1) {
			for (var i = 0; i < array_length(starbullet); i += 1) {
				with (starbullet[i])
					instance_destroy();
			}

			starbullet = [];
		}
	}

	if (attacktimer >= 60 && attackcon == 1) {
		snd_play(snd_crow);
		attackcon = 2;
		shot = 1;
		var count = floor(4 + (min(attackvolley, difficulty_capped) / 4.15));

		if (mazemode)
			count = 3;

		flip *= -1;

		if (overworld) {
			for (var i = 0; i < count; i += 1) {
				starbullet[i] = instance_create(x + (17 * xmake), y + 42, obj_overworld_dashbullet);
				starbullet[i].timermax = 1;
				starbullet[i].flip = 1;
				configure_bullet(starbullet[i], i, target, count);
			}
		} else {
			for (var i = 0; i < count; i += 1) {
				starbullet[i] = instance_create(x + (17 * xmake), y + 42, obj_plat_bulletblue);
				configure_bullet(starbullet[i], i, target, count);
			}
		}
	}

	var lim = 80;

	if (mazemode)
		lim = lerp(80, 66, min(attackvolley, difficulty_capped) / volleymax);

	if (attacktimer >= (lim - min(4, attackvolley, difficulty_capped)))
		animcon = true;

	if (attacktimer >= lim) {
		animcon = false;

		if (attackvolley < volleymax) {
			attackvolley++;
			attacktimer = 46 + min(16, attackvolley, difficulty_capped);

			if (mazemode == 1)
				attacktimer = 41 + min(6, attackvolley * 2, difficulty_capped);

			attackcon = 1;

			if (attackmode == 2)
				attacktimer += 7;
		} else {
			attackvolley = 1;
			siner = 0;
			wing_index = 0;
			attackcon = 0;
			attacktimer = 0;

			with (obj_plat_loopboundary)
				instance_destroy();

			with (obj_dw_cliff_kawkawdash)
				starwalker_defeated();

			if (attackmode == 2) {
				scr_lerpvar("y", y, y - 300, 30, -1, "in");
				scr_delay_var("beatcon", 0.5, 31);
			}
		}
	}
}

if (i_ex(shadow)) {
	if (attackcon == -1)
		shadow.visible = 0;
	else
		shadow.visible = 1;

	if (mazemode == 1)
		shadow.visible = 0;

	shadow.x = x;
	shadow.y = shadowy;
	shadow.sprite_index = spr_starwalker_wings_tropical;
	shadow.image_index = wing_index;

	if (attackcon == 1) {
		shadow.sprite_index = spr_starwalker_attack;
		shadow.image_index = 0;
		shadow.image_xscale = xmake;
	}

	if (attackcon == 2) {
		shadow.sprite_index = spr_starwalker_attack;
		shadow.image_index = 1;
		shadow.image_xscale = xmake;
	}
}

if (beatcon == 0.5) {
	var newpos = scr_genmarker("starwalker");

	if (instance_exists(newpos)) {
		x = newpos.x;
		y = newpos.y;
	}

	beatcon = 0.6;
	vspeed = 0;
	hspeed = 0;
}

if (beatcon == 1) {
	if (target.object_index == obj_mainchara) {
		with (target)
			battlemode = 0;
	}

	if (global.interact == 0) {
		with (obj_dw_garden_starwalkerdash)
			starwalker_defeated();

		global.interact = 1;
		beattimer = 0;
		beatcon = 2;
	}
}

if (beatcon == 2) {
	beattimer += 1;

	if (instance_exists(dead)) {
		if (dead.x < (camerax() - 100) && global.interact != 0) {
			with (obj_dw_garden_starwalkerdash)
				starwalker_gone();

			with (dead)
				instance_destroy();

			global.interact = 0;
			beatcon = 3;

			with (obj_bulletarea_neo)
				instance_destroy();

			instance_destroy();
		}
	}
}

with (obj_overworld_dashbullet) {
	with (instance_place(x, y + 40, obj_dw_cliffs_tallgrass))
		touching = true;
}
