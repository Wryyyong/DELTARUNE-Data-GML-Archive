enum e__VW {
	XView,
	YView,
	WView,
	HView,
	Angle,
	HBorder,
	VBorder,
	HSpeed,
	VSpeed,
	Object,
	Visible,
	XPort,
	YPort,
	WPort,
	HPort,
	Camera,
	SurfaceID
}

if (!surface_exists(healthbar_surf))
	healthbar_surf = surface_create(96, 250);

surface_set_target(healthbar_surf);
draw_clear_alpha(c_white, 0);
var _size = 60;
var _tensionsize = lerp(-1, 75, maxtensionlimitpercent / 100);
var _a = 0;
yy = __view_get(e__VW.YView, 0);
y = yy + 40;

if (global.chapter == 5 && i_ex(obj_pink_enemy)) {
	var _size_bottom = _size + 43 + _tensionsize;
	var _barheight = 23 + (_tensionsize * 2);
	draw_sprite(spr_tensionbar_parts, 3, 0, (_size + 20) - _tensionsize);

	repeat (round(_tensionsize)) {
		draw_sprite(spr_tensionbar_parts, 4, 0, (_size + 43) - _a);
		_a++;
	}

	_a = 0;

	repeat (round(_tensionsize)) {
		draw_sprite(spr_tensionbar_parts, 4, 0, _size + 43 + _a);
		_a++;
	}

	_a = 0;
	draw_sprite(spr_tensionbar_parts, 5, 0, _size_bottom);

	if (apparent < current) {
		draw_set_color(c_red);
		d_rectangle(3, _size_bottom + 20, 21, (_size_bottom + 20) - lerp(0, _barheight + 20, current / maxtensionlimit), false);
		draw_set_color(c_orange);
		d_rectangle(3, _size_bottom + 20, 21, (_size_bottom + 20) - lerp(0, _barheight + 20, apparent / maxtensionlimit), false);
	}

	if (apparent > current) {
		draw_set_color(c_white);
		d_rectangle(3, _size_bottom + 20, 21, (_size_bottom + 20) - lerp(0, _barheight + 20, apparent / maxtensionlimit), false);
		draw_set_color(c_orange);

		if (maxed == 1)
			draw_set_color(merge_color(c_yellow, c_orange, 0.5));

		d_rectangle(3, _size_bottom + 20, 21, (_size_bottom + 20) - lerp(0, _barheight + 20, current / maxtensionlimit), false);
	}

	if (apparent == current) {
		draw_set_color(c_orange);

		if (maxed == 1)
			draw_set_color(merge_color(c_yellow, c_orange, 0.5));

		d_rectangle(3, 0 + _size_bottom + 20, 21, (_size_bottom + 20) - lerp(0, _barheight + 20, current / maxtensionlimit), false);
	}

	if (global.tensionselect > 0) {
		tsiner += 1;
		draw_set_color(c_white);
		draw_set_alpha(abs(sin(tsiner / 8) * 0.5) + 0.2);
		theight = (_size_bottom + 20) - lerp(0, _barheight + 20, apparent / maxtensionlimit);
		theight2 = theight + lerp(0, _barheight + 20, global.tensionselect / maxtensionlimit);

		if (theight2 > (_size_bottom + 22)) {
			theight2 = _size_bottom + 22;
			draw_set_color(c_dkgray);
			draw_set_alpha(0.7);
		}

		d_rectangle(3, theight, 21, theight2, false);
		draw_set_alpha(1);
	}

	draw_sprite(spr_tensionbar_parts, 0, 0, (_size + 20) - _tensionsize);
	draw_sprite(spr_tensionbar_parts, 2, 0, _size_bottom + 1);
	gpu_set_blendmode(bm_subtract);
	draw_sprite_ext(spr_tensionbar_cutout_parts, 0, 0, (_size + 20) - _tensionsize, 1, 1, 0, c_white, 1);
	draw_sprite_ext(spr_tensionbar_cutout_parts, 1, 0, _size_bottom + 1, 1, 1, 0, c_white, 1);
	gpu_set_blendmode(bm_normal);

	if (i_ex(obj_pink_tension_glow) && obj_pink_tension_glow.alphamod >= 0) {
		if (obj_pink_tension_glow.alphamod == 1) {
			repeat (3) {
				with (obj_tensionbar) {
					with (instance_create(x + irandom(25), ((_size + 100) - _tensionsize) + irandom(_tensionsize * 2), obj_marker)) {
						var _dur = 10 + irandom(5);
						sprite_index = spr_kissheart;
						image_xscale = 1.5;
						image_yscale = 1.5;
						image_speed = 5 / _dur;
						speed = 3 + random(3);
						direction = 90;
						scr_lerpvar("speed", speed, 0, _dur);
						scr_lerpvar("image_alpha", 1, 0.25, _dur);
						scr_script_delayed(instance_destroy, _dur);
					}
				}
			}
		}

		gpu_set_fog(1, c_white, 0, 0);
		_size_bottom = _size + 43 + _tensionsize;
		_barheight = 23 + (_tensionsize * 2);
		draw_sprite_ext(spr_tensionbar_parts, 3, 0, (_size + 20) - _tensionsize, 1, 1, 0, c_white, obj_pink_tension_glow.alphamod);

		repeat (round(_tensionsize)) {
			draw_sprite_ext(spr_tensionbar_parts, 4, 0, (_size + 43) - _a, 1, 1, 0, c_white, obj_pink_tension_glow.alphamod);
			_a++;
		}

		_a = 1;

		repeat (round(_tensionsize - 1)) {
			draw_sprite_ext(spr_tensionbar_parts, 4, 0, _size + 43 + _a, 1, 1, 0, c_white, obj_pink_tension_glow.alphamod);
			_a++;
		}

		_a = 0;
		draw_sprite_ext(spr_tensionbar_parts, 5, 0, _size_bottom, 1, 1, 0, c_white, obj_pink_tension_glow.alphamod);
		gpu_set_fog(0, c_white, 0, 0);
	}
} else {
	draw_sprite(spr_tensionbar, 1, 0, 0);
}

if (abs(apparent - global.tension) < 20)
	apparent = global.tension;

if (apparent < global.tension)
	apparent += 20;

if (apparent > global.tension)
	apparent -= 20;

if (apparent != current) {
	changetimer += 1;

	if (changetimer > 15) {
		if ((apparent - current) > 0)
			current += 2;

		if ((apparent - current) > 10)
			current += 2;

		if ((apparent - current) > 25)
			current += 3;

		if ((apparent - current) > 50)
			current += 4;

		if ((apparent - current) > 100)
			current += 5;

		if ((apparent - current) < 0)
			current -= 2;

		if ((apparent - current) < -10)
			current -= 2;

		if ((apparent - current) < -25)
			current -= 3;

		if ((apparent - current) < -50)
			current -= 4;

		if ((apparent - current) < -100)
			current -= 5;

		if (abs(apparent - current) < 3)
			current = apparent;
	}
}

if (global.chapter == 5 && i_ex(obj_pink_enemy)) {
} else if (current > 0) {
	if (apparent < current) {
		draw_set_color(c_red);
		d_rectangle(3, (0 + sprite_height) - 1, (0 + sprite_width) - 1, (0 + sprite_height) - ((current / global.maxtension) * sprite_height), false);
		draw_set_color(c_orange);
		d_rectangle(3, (0 + sprite_height) - 1, (0 + sprite_width) - 1, (0 + sprite_height) - ((apparent / global.maxtension) * sprite_height), false);
	}

	if (apparent > current) {
		draw_set_color(c_white);
		d_rectangle(3, (0 + sprite_height) - 1, (0 + sprite_width) - 1, (0 + sprite_height) - ((apparent / global.maxtension) * sprite_height), false);
		draw_set_color(c_orange);

		if (maxed == 1)
			draw_set_color(merge_color(c_yellow, c_orange, 0.5));

		d_rectangle(3, (0 + sprite_height) - 1, (0 + sprite_width) - 1, (0 + sprite_height) - ((current / global.maxtension) * sprite_height), false);
	}

	if (apparent == current) {
		draw_set_color(c_orange);

		if (maxed == 1)
			draw_set_color(merge_color(c_yellow, c_orange, 0.5));

		d_rectangle(3, (0 + sprite_height) - 1, (0 + sprite_width) - 1, (0 + sprite_height) - ((current / global.maxtension) * sprite_height), false);
	}

	if (glowup > 0) {
		d3d_set_fog(true, c_white, 0, 1);
		draw_set_alpha(glowup);
		gpu_set_colourwriteenable(true, true, true, false);

		if (apparent < current) {
			draw_set_color(c_red);
			d_rectangle(3, (0 + sprite_height) - 1, (0 + sprite_width) - 1, (0 + sprite_height) - ((current / global.maxtension) * sprite_height), false);
			draw_set_color(c_orange);
			d_rectangle(3, (0 + sprite_height) - 1, (0 + sprite_width) - 1, (0 + sprite_height) - ((apparent / global.maxtension) * sprite_height), false);
		}

		if (apparent > current) {
			draw_set_color(c_white);
			d_rectangle(3, (0 + sprite_height) - 1, (0 + sprite_width) - 1, (0 + sprite_height) - ((apparent / global.maxtension) * sprite_height), false);
			draw_set_color(c_orange);

			if (maxed == 1)
				draw_set_color(merge_color(c_yellow, c_orange, 0.5));

			d_rectangle(3, (0 + sprite_height) - 1, (0 + sprite_width) - 1, (0 + sprite_height) - ((current / global.maxtension) * sprite_height), false);
		}

		if (apparent == current) {
			draw_set_color(c_orange);

			if (maxed == 1)
				draw_set_color(merge_color(c_yellow, c_orange, 0.5));

			d_rectangle(3, (0 + sprite_height) - 1, (0 + sprite_width) - 1, (0 + sprite_height) - ((current / global.maxtension) * sprite_height), false);
		}

		d3d_set_fog(false, c_white, 0, 1);
		draw_set_alpha(1);
		gpu_set_colourwriteenable(true, true, true, true);
		glowup -= 0.1;
	}
}

toylet = 0;

try {
	if (global.tensionselect >= 0)
		toylet = 1;
} catch (_ex) {
	toylet = 2;
}

if (toylet == 2)
	snd_play(snd_splat);

if (global.chapter == 5 && i_ex(obj_pink_enemy)) {
} else if (global.tensionselect > 0) {
	tsiner += 1;
	draw_set_color(c_white);
	draw_set_alpha(abs(sin(tsiner / 8) * 0.5) + 0.2);
	theight = (0 + sprite_height) - ((current / global.maxtension) * sprite_height);
	theight2 = theight + ((global.tensionselect / global.maxtension) * sprite_height);

	if (theight2 > ((0 + sprite_height) - 1)) {
		theight2 = (0 + sprite_height) - 1;
		draw_set_color(c_dkgray);
		draw_set_alpha(0.7);
	}

	d_rectangle(3, theight2, (0 + sprite_width) - 1, theight, false);
	draw_set_alpha(1);
}

if (apparent > 20 && apparent < global.maxtension) {
	if (global.chapter == 5 && i_ex(obj_pink_enemy)) {
	} else {
		draw_sprite(spr_tensionmarker, 0, 3, (0 + sprite_height) - ((current / global.maxtension) * sprite_height));
	}
}

if (global.chapter == 5 && i_ex(obj_pink_enemy)) {
} else {
	draw_sprite(spr_tensionbar, 0, 0, 0);
}

gpu_set_blendmode(bm_subtract);

if (global.chapter == 5 && i_ex(obj_pink_enemy)) {
} else {
	draw_sprite_ext(spr_tensionbar_cutout, 0, 0, 0, 1, 1, 0, c_white, 1);
}

gpu_set_blendmode(bm_normal);
surface_reset_target();
draw_surface(healthbar_surf, x, y);
draw_sprite(spr_tplogo, 0, x - 30, y + 30);
draw_set_color(c_white);
scr_84_set_draw_font("mainbig");
flashsiner += 1;
tamt = floor((apparent / global.maxtension) * 100);
maxed = 0;

if (tamt < 100) {
	draw_text(x - 30, y + 70, string_hash_to_newline(string(floor((apparent / global.maxtension) * 100))));

	if (i_ex(obj_pink_enemy)) {
		var __y = 95;
		draw_text(x - 30, y + __y, stringsetloc("/", "obj_tensionbar_slash_Draw_0_gml_230_0"));

		if (maxtensionlimitpercent == 100)
			draw_text_transformed(x - 31, y + __y + 27, stringset(string(maxtensionlimitpercent)), 0.6, 1, 0);
		else
			draw_text(x - 31, y + __y + 27, stringset(string(maxtensionlimitpercent)));
	} else {
		draw_text(x - 25, y + 95, string_hash_to_newline(stringsetloc("%", "obj_tensionbar_slash_Draw_0_gml_18_0")));
	}

	if (glowup > 0) {
		d3d_set_fog(true, c_white, 0, 1);
		draw_set_alpha(glowup);
		gpu_set_colourwriteenable(true, true, true, false);
		draw_text(x - 30, y + 70, string_hash_to_newline(string(floor((apparent / global.maxtension) * 100))));
		draw_text(x - 25, y + 95, string_hash_to_newline(stringsetloc("%", "obj_tensionbar_slash_Draw_0_gml_18_0")));
		d3d_set_fog(false, c_white, 0, 1);
		draw_set_alpha(1);
		gpu_set_colourwriteenable(true, true, true, true);
	}
}

if (tamt >= 100) {
	maxed = 1;
	draw_set_color(c_yellow);
	draw_text(x - 28, y + 70, string_hash_to_newline(stringsetloc("M", "obj_tensionbar_slash_Draw_0_gml_25_0")));
	draw_text(x - 24, y + 90, string_hash_to_newline(stringsetloc("A", "obj_tensionbar_slash_Draw_0_gml_26_0")));
	draw_text(x - 20, y + 110, string_hash_to_newline(stringsetloc("X", "obj_tensionbar_slash_Draw_0_gml_27_0")));

	if (glowup > 0) {
		d3d_set_fog(true, c_white, 0, 1);
		draw_set_alpha(glowup);
		gpu_set_colourwriteenable(true, true, true, false);
		draw_text(x - 28, y + 70, string_hash_to_newline(stringsetloc("M", "obj_tensionbar_slash_Draw_0_gml_25_0")));
		draw_text(x - 24, y + 90, string_hash_to_newline(stringsetloc("A", "obj_tensionbar_slash_Draw_0_gml_26_0")));
		draw_text(x - 20, y + 110, string_hash_to_newline(stringsetloc("X", "obj_tensionbar_slash_Draw_0_gml_27_0")));
		d3d_set_fog(false, c_white, 0, 1);
		draw_set_alpha(1);
		gpu_set_colourwriteenable(true, true, true, true);
	}
}
