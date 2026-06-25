event_inherited();

if (global.pause_plat)
	exit;

if (is_stunned) {
	hspeed = 0;
	vspeed = 0;

	with (obj_dw_fcastle_orange_gauntlet) {
		with (npc_seth) {
			if (sprite_draw != 6736) {
				x += 20;
				force_animation(6736);
			}
		}
	}

	exit;
}

if (sinertimer++)
	spawntimer++;

timer++;
y = y_anchor + (sin(sinertimer * 0.15) * sineamp);

if (spawntimer == 1)
	difficulty_scaling = lerp(0, 1, clamp01(1 - ((hp / __max_hp) * 2)));

if (spawntimer >= lerp(60, 45, difficulty_scaling)) {
	spawntimer = 0;
	var xx = camerax() + random_range(100, 540);
	var yy = cameray() + random_range(160, 200);
	var spawner = instance_create_depth(xx, yy, depth, obj_flower_spawner, {
		skip_enemysetup: true
	});

	with (spawner) {
		image_blend = c_aqua;
		colored = true;
		obj_index = 542;

		with (obj_dw_fcastle_orange_gauntlet) {
			with (npc_aqua) {
				scr_script_delayed(function() {
					if (animstate < 2) {
						aqua_anchor_x -= 3;
						aqua_anchor_y -= 3;
						force_animation(2396);
						sprite_image_index = 0;
					}
				}, 10);
				scr_script_delayed(function() {
					if (animstate < 2) {
						aqua_anchor_x += 3;
						aqua_anchor_y += 3;
						force_animation(7721);
					}
				}, 28);
			}
		}
	}
}

if (con == 0) {
	if (!instance_exists(small_aqua)) {
		with (obj_plat_enm_aqua_small) {
			if (con == 0) {
				other.small_aqua = self;
				other.lerptimer = 0;
				break;
			}
		}

		hspeed = scr_approach(hspeed, 0, 0.1);
	}

	if (instance_exists(small_aqua)) {
		hspeed = 0;
		vspeed = 0;

		if (lerptimer == 0) {
			remx = x;
			remy = y_anchor;
		}

		lerptimer = scr_approach(lerptimer, 1, lerp(0.05, 0.1, difficulty_scaling));
		var lerper = ease_inout_quad(lerptimer, 0, 1, 1);
		var lerper2 = ease_inout_back(lerptimer, 0, 1, 1);
		x = lerp(remx, small_aqua.x, lerper);
		y_anchor = lerp(remy, small_aqua.y - 40, lerper2);

		if (lerptimer == 1) {
			small_aqua.con = 0.5;
			con = 1;
			timer = 0;
			lerptimer = 0;
			small_aqua.depth = depth + 10;
		}
	} else {
		var target = 910;

		if (instance_exists(target)) {
			if (x < target.x)
				hspeed += 0.1;
			else
				hspeed -= 0.35;

			if (y < (target.y - 100))
				vspeed += 0.1;
			else
				vspeed -= 0.35;

			hspeed = clamp(hspeed, -12, 12);
			vspeed = clamp(vspeed, -6, 6);
		}
	}
} else if (con == 1) {
	if (timer == 1) {
		scr_lerpvar("sineamp", 8, 0, 6);
		sprite_index = spr_enemy_book_front_shut;
		scr_lerpvar("image_index", 0, 2, 4);
		image_index = 0;
		image_speed = 0;
		scr_lerpvar("y_anchor", y_anchor, y_anchor + 40, 4, 1, "out");
	}

	if (!instance_exists(small_aqua)) {
		con = 0;
		timer = 0;
		lerptimer = 0;
		small_aqua = -4;
	}

	if (timer == 6) {
		if (instance_exists(small_aqua)) {
			with (small_aqua)
				flatten();

			snd_play(snd_paperbreak);

			with (instance_create(x, y + 30, obj_animation)) {
				sprite_index = spr_plat_vfx_book_slam;
				image_speed = 0.5;
				scr_darksize();
			}
		}
	}

	if (timer == 30) {
		sprite_index = spr_enemy_book_front_idle;
		image_speed = 0.25;
		scr_lerpvar("sineamp", 0, 8, 6);
	}

	if (timer >= lerp(45, 31, difficulty_scaling)) {
		con = 0;
		timer = 0;
		lerptimer = 0;
		small_aqua = -4;
	}
}
