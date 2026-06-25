draw_set_alpha(image_alpha);
var _color_flash_slider = 0;

if (mode == 1)
	_color_flash_slider = clamp(1 - ((life_time - 2) / 5), 0, 1);

var _original_x = x;
var _original_y = y;
x = floor(0.5 + x);
y = floor(0.5 + y);
var _boxw = 96;
var _boxh = 48;
var _thickness = 1;
var _pulsate = life_time;

with (obj_pink_enemy)
	_pulsate = explosiontimer;

if (mode == 0) {
	_col = merge_color(c_yellow, c_red, clamp(((_pulsate % 40) / 40) * 2, 0, 1));

	if (whiteflash > 0)
		_col = merge_color(_col, c_white, whiteflash);

	draw_set_color(_col);

	if ((_pulsate % 40) < 2)
		_thickness = 3;
	else if ((_pulsate % 40) < 4)
		_thickness = 2;
} else {
	_col = merge_color(c_white, dialogueboxcolor, min(1 - _color_flash_slider, 0.25 + (0.75 * clamp(((_pulsate % 40) / 40) * 2, 0, 1))));

	if (whiteflash > 0)
		_col = merge_color(_col, c_white, whiteflash);

	draw_set_color(_col);

	if ((_pulsate % 40) < 1)
		_thickness = 2;
	else if ((_pulsate % 40) < 2)
		_thickness = 3;
	else if ((_pulsate % 40) < 5)
		_thickness = 2;
}

d_rectangle(x - (_boxw / 2) - _thickness, y - (_boxh / 2) - _thickness, x + (_boxw / 2) + _thickness, y + (_boxh / 2) + _thickness, 0);
var _col = merge_color(c_black, c_white, _color_flash_slider);

if (whiteflash > 0)
	_col = merge_color(_col, c_white, whiteflash);

draw_set_color(_col);
d_rectangle(x - (_boxw / 2), y - (_boxh / 2), x + (_boxw / 2), y + (_boxh / 2), 0);
draw_set_font(scr_84_get_font("mainbig"));
draw_set_halign(fa_center);
draw_set_valign(fa_top);

switch (mode) {
	case 0:
		draw_set_color(c_red);
		var _txt = stringsetloc("DIE!", "obj_pinknodeact_slash_Draw_0_gml_68_0");
		var _txt_width = string_width(_txt);
		draw_text_transformed(x + 2, y - 26, _txt, 1, 1.5, 0);
		break;

	case 1:
		draw_set_color(c_white);
		var _txt;

		switch (difficulty) {
			case 0:
				_txt = stringsetloc("Stop!", "obj_pinknodeact_slash_Draw_0_gml_77_0");
				break;

			case 1:
				_txt = stringsetloc("Calm down!", "obj_pinknodeact_slash_Draw_0_gml_78_0");
				break;

			case 2:
				_txt = stringsetloc("Don't cry!", "obj_pinknodeact_slash_Draw_0_gml_79_0");
				break;

			default:
				_txt = stringsetloc("It's OK!", "obj_pinknodeact_slash_Draw_0_gml_80_0");
		}

		var _txt_width = string_width(_txt);
		draw_text_transformed(x + 2, y - 26, _txt, 90 / string_width(_txt), 1.5, 0);
		break;
}

draw_set_halign(fa_left);
x = _original_x;
y = _original_y;
draw_set_alpha(1);
