if (sprite_index == spr_orange_screenpunch) {
	draw_self();
	exit;
}

if (punchomelettimer > 41 && gravity == 0 && punchomeletcon == 2)
	draw_sprite_ext(spr_enemy_orange_energytrail, image_index / 3, x + 66, y + 74, 1, 1, image_angle, image_blend, 0.7);

var gloves_visible = true;

if (idlesprite == spr_orange_notsmile || idlesprite == spr_orange_cry || idlesprite == spr_orange_mad || idlesprite == spr_orange_proud_left2 || idlesprite == spr_orange_stick_tongue_out || idlesprite == spr_orange_lookup || idlesprite == spr_enemy_orange_down_sad || idlesprite == spr_orange_surprised)
	gloves_visible = false;

var _xoffset = 0;
var _yoffset = 0;

if (idlesprite == spr_orange_proud_left2)
	_xoffset = -10;

if (idlesprite == spr_orange_mad)
	_xoffset = -10;

if (idlesprite == spr_orange_cry)
	_xoffset = -10;

if (idlesprite == spr_orange_stick_tongue_out)
	_xoffset = -10;

if (idlesprite == spr_orange_lookup)
	_xoffset = -10;

scr_enemy_drawhurt_generic();

if (state == 0) {
	if (gloves_visible) {
		draw_monster_body_part(spr_enemy_orange_glove_back, 0, x - (7 * sign(image_xscale)), y + 14 + (sin(siner * 0.7) * 2));

		if (i_ex(obj_oflash) && obj_oflash.target == id) {
			d3d_set_fog(true, c_white, 0, 1);
			draw_sprite_ext(spr_enemy_orange_glove_back, 0, x - (7 * sign(image_xscale)), y + 14 + (sin(siner * 0.7) * 2), image_xscale, image_yscale, image_angle, image_blend, sin(obj_oflash.siner / 3));
			d3d_set_fog(false, c_black, 0, 0);
		}
	}

	fsiner += 1;
	siner += 0.16666666666666666;
	thissprite = idlesprite;

	if (global.mercymod[myself] >= global.mercymax[myself])
		thissprite = sparedsprite;

	draw_monster_body_part(thissprite, siner, x + _xoffset, y);

	if (gloves_visible) {
		draw_monster_body_part(spr_enemy_orange_glove_front, 0, x + (25 * sign(image_xscale)), y + 14 + (sin(siner * 0.7) * 2));

		if (i_ex(obj_oflash) && obj_oflash.target == id) {
			d3d_set_fog(true, c_white, 0, 1);
			draw_sprite_ext(spr_enemy_orange_glove_front, 0, x + (25 * sign(image_xscale)), y + 14 + (sin(siner * 0.7) * 2), image_xscale, image_yscale, image_angle, image_blend, sin(obj_oflash.siner / 3));
			d3d_set_fog(false, c_black, 0, 0);
		}
	}
}

if (state == 8) {
	if (punchomelettimer == 36 || punchomelettimer == 37 || punchomelettimer == 38) {
		d3d_set_fog(true, c_white, 0, 1);
		draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_xscale, image_blend, image_alpha);
		d3d_set_fog(false, c_black, 0, 0);
	} else {
		if (sprite_index == spr_orange_proud) {
			_xoffset = -8;
			_yoffset = 1;
		}

		draw_sprite_ext(sprite_index, image_index, x + _xoffset, y + _yoffset, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
	}
}

if (becomeflash == 0)
	flash = 0;

becomeflash = 0;

if (i_ex(obj_orange_green_controller) && show_omelet_ring == true && uppercut_life != 5 && !i_ex(obj_move_to_point) && obj_green_enemy.x == obj_green_enemy.xstart && !i_ex(obj_green_egg_heal) && obj_orange_green_controller.healing_egg_con == 0) {
	var _i = 0;
	omelet_ring_dir += 2;

	if (acting >= 2 && acting < 4) {
	} else if (uppercut_life == -1) {
		repeat (6) {
			var _alpha = 1;
			draw_sprite_ext(spr_bullet_green_egg, 0, x + 19 + lengthdir_x(omelet_ring_len, omelet_ring_dir + (_i * 60)), y + 16 + lengthdir_y(omelet_ring_len, omelet_ring_dir + (_i * 60)), 1, 1, 0, c_white, _alpha);
			_i++;
		}
	} else if (uppercut_life == -2) {
		repeat (7) {
			var _alpha = 1;
			draw_sprite_ext(spr_bullet_green_egg, 0, x + 19 + lengthdir_x(omelet_ring_len, omelet_ring_dir + (_i * 51)), y + 16 + lengthdir_y(omelet_ring_len, omelet_ring_dir + (_i * 51)), 1, 1, 0, c_white, _alpha);
			_i++;
		}
	} else if (uppercut_life <= -3) {
		repeat (8) {
			var _alpha = 1;
			draw_sprite_ext(spr_bullet_green_egg, 0, x + 19 + lengthdir_x(omelet_ring_len, omelet_ring_dir + (_i * 45)), y + 16 + lengthdir_y(omelet_ring_len, omelet_ring_dir + (_i * 45)), 1, 1, 0, c_white, _alpha);
			_i++;
		}
	} else {
		repeat (5) {
			var _alpha = 0.15;

			if (uppercut_life <= 4 && _i == 1)
				_alpha = 1;

			if (uppercut_life <= 3 && _i == 2)
				_alpha = 1;

			if (uppercut_life <= 2 && _i == 3)
				_alpha = 1;

			if (uppercut_life <= 1 && _i == 4)
				_alpha = 1;

			if (uppercut_life == 0 && _i == 0)
				_alpha = 1;

			draw_sprite_ext(spr_bullet_green_egg, 0, x + 19 + lengthdir_x(omelet_ring_len, omelet_ring_dir + (_i * 72)), y + 16 + lengthdir_y(omelet_ring_len, omelet_ring_dir + (_i * 72)), 1, 1, 0, c_white, _alpha);
			_i++;
		}
	}
}

if (uppercutcon == 2)
	uppercutcon = -1;

if (uppercutcon == 1)
	uppercutcon = 2;

if (uppercutcon == 0) {
	for (i = 0; i < 40; i++)
		draw_sprite_ext(sprite_index, image_index, lerp(uppercutx1, uppercutx2, i / 40), lerp(uppercuty1, uppercuty2, i / 40), image_xscale, image_yscale, image_angle, image_blend, 0.2 + (i / 80));

	uppercutcon = 1;
} else if (uppercutcon == 2) {
	for (i = 0; i < 40; i++)
		draw_sprite_ext(sprite_index, image_index, lerp(uppercutx1, uppercutx2, i / 40), lerp(uppercuty1, uppercuty2, i / 40), image_xscale, image_yscale, image_angle, image_blend, (0.2 + (i / 80)) * 0.5);
}
