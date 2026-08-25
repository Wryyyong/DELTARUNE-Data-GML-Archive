var _scale = 2;

if (global.chapter == 5 && normalsprite == spr_gameshow_drowningRalsei_ralsei_origin_edit)
	_scale = 1;

var __x = 0;
var __y = 0;

if (i_ex(obj_flowery_hero_flower) && i_ex(obj_herosusie)) {
	if (thissprite == obj_herosusie.spellreadysprite) {
		__x = -38;
		__y = -28;
	}

	if (thissprite == obj_herosusie.spellsprite) {
		__x = -38;
		__y = -57;
	}

	if (thissprite == obj_herosusie.itemreadysprite)
		__x = -38;

	if (thissprite == obj_herosusie.itemsprite)
		__x = -38;
}

if (hurt == 1 && state != 8 && global.hp[global.char[myself]] > 0) {
	if (global.faceaction[myself] != 4) {
		specdraw = 1;
		draw_sprite_ext(hurtsprite, hurtindex, (x - 20) + (hurtindex * 10), y, _scale, _scale, 0, image_blend, image_alpha);
	} else {
		specdraw = 1;
		thissprite = defendsprite;
		index = defendtimer;
		draw_sprite_ext(defendsprite, defendtimer, (x - 20) + (hurtindex * 10), y, _scale, _scale, 0, image_blend, image_alpha);
	}
}

if (specdraw == 0 && state != 8) {
	sprite_index = thissprite;
	image_index = index;
	draw_sprite_ext(thissprite, index, x + __x, y + __y, _scale, _scale, 0, image_blend, image_alpha);

	if (flash == 1) {
		fsiner += 1;
		d3d_set_fog(true, c_white, 0, 1);
		draw_sprite_ext(thissprite, index, x + __x, y + __y, _scale, _scale, 0, image_blend, (-cos(fsiner / 5) * 0.4) + 0.6);
		d3d_set_fog(false, c_black, 0, 0);
	}

	if (i_ex(obj_flowery_enemy) && object_index == obj_herosusie) {
		for (var i = 0; i < instance_number(obj_oflash); i++) {
			flash[i] = instance_find(obj_oflash, i);

			if (object_get_name(flash[i].target.object_index) == "obj_herosusie") {
				d3d_set_fog(true, c_white, 0, 1);
				draw_sprite_ext(thissprite, index, x + __x, y + __y, _scale, _scale, 0, image_blend, sin(flash[i].siner / 3));
				d3d_set_fog(false, c_black, 0, 0);
			}
		}
	}

	if (pinkflashtimer > 0) {
		lightpink = make_color_rgb(247, 91, 200);
		d3d_set_fog(true, lightpink, 0, 1);
		draw_sprite_ext(thissprite, index, x, y, _scale, _scale, 0, image_blend, pinkflashtimer / 5);
		d3d_set_fog(false, c_black, 0, 0);
		pinkflashtimer--;
	}
}

if (state == 8) {
	if (sprite_index == spr_susie_cook_ja) {
		image_xscale = 1;
		image_yscale = 1;
	}

	if (sprite_index == spr_susie_cook) {
		image_xscale = 1;
		image_yscale = 1;
	}

	draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, image_blend, image_alpha);

	if (sprite_index == spr_susie_cook_ja) {
		image_xscale = 2;
		image_yscale = 2;
	}

	if (sprite_index == spr_susie_cook) {
		image_xscale = 2;
		image_yscale = 2;
	}
}

specdraw = 0;

if (becomeflash == 0)
	flash = 0;

becomeflash = 0;

if (global.targeted[myself] == 1 && global.mnfight == 1 && global.chapter == 1)
	draw_sprite_ext(spr_chartarget, siner / 10, x, y, _scale, _scale, 0, c_white, 1);

if (mercycon == 1) {
	if (mercyalpha < 1)
		mercyalpha += 0.1;
} else if (mercyalpha > -1) {
	mercyalpha -= 0.1;
}

if (mercy > 0) {
	var _xoffset = 0;
	var _yoffset = 0;
	var _mercystring = stringsetloc("MERCY", "obj_heroparent_slash_Draw_0_gml_90_0");

	if (object_index == obj_herokris) {
		_xoffset = 0;
		_yoffset = -2;
	}

	if (object_index == obj_herosusie) {
		_xoffset = 12;
		_yoffset = -4;
	}

	if (object_index == obj_heroralsei) {
		_xoffset = 6;
		_yoffset = 2;
	}

	scr_84_set_draw_font("main");
	draw_set_alpha(mercyalpha);
	draw_set_color(c_white);
	draw_text(x + 10 + _xoffset, (y - 16) + _yoffset, _mercystring);
	draw_set_color(merge_color(c_orange, c_red, 0.5));
	d_rectangle(x + 10 + _xoffset, y + 0 + _yoffset, x + _xoffset + (mercymax * 0.5), y + 6 + _yoffset, false);
	draw_set_color(c_yellow);
	d_rectangle(x + 10 + _xoffset, y + 0 + _yoffset, x + _xoffset + (mercy * 0.5), y + 6 + _yoffset, false);
	draw_set_alpha(1);
}
