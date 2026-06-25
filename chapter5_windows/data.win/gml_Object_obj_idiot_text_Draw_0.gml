scr_84_set_draw_font("main");
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
var _idiot_text = stringsetloc("IDIOT!!!!!", "obj_idiot_text_slash_Draw_0_gml_5_0");

if (i_ex(obj_date_controller) && i_ex(obj_pink_enemy) && obj_date_controller.questioncount == 2 && obj_pink_enemy.datecount == 1)
	_idiot_text = stringsetloc("WRONG!!!!!", "obj_idiot_text_slash_Draw_0_gml_8_0");

var _w = 2;

if (con == 1) {
	draw_set_color(c_white);

	if (i_ex(obj_date_controller) && obj_date_controller.pinkportraitalpha2 != 0)
		draw_set_color(merge_color(c_black, c_gray, 0.1));

	draw_text_transformed(x - _w, y, _idiot_text, 2, 2, 0);
	draw_text_transformed(x - _w, y - _w, _idiot_text, 2, 2, 0);
	draw_text_transformed(x - _w, y + _w, _idiot_text, 2, 2, 0);
	draw_text_transformed(x + _w, y, _idiot_text, 2, 2, 0);
	draw_text_transformed(x + _w, y + _w, _idiot_text, 2, 2, 0);
	draw_text_transformed(x + _w, y - _w, _idiot_text, 2, 2, 0);
	draw_text_transformed(x, y + _w, _idiot_text, 2, 2, 0);
	draw_text_transformed(x, y - _w, _idiot_text, 2, 2, 0);
	draw_set_color(merge_color(c_black, c_gray, 0.1));

	if (i_ex(obj_date_controller) && obj_date_controller.pinkportraitalpha2 != 0)
		draw_set_color(make_color_rgb(255, 138, 144));

	draw_text_transformed(x, y, _idiot_text, 2, 2, 0);
}

if (con == 0) {
	draw_set_color(merge_color(c_black, c_gray, 0.1));
	draw_text_transformed(x - _w, y, _idiot_text, 2, 2, 0);
	draw_text_transformed(x - _w, y - _w, _idiot_text, 2, 2, 0);
	draw_text_transformed(x - _w, y + _w, _idiot_text, 2, 2, 0);
	draw_text_transformed(x + _w, y, _idiot_text, 2, 2, 0);
	draw_text_transformed(x + _w, y + _w, _idiot_text, 2, 2, 0);
	draw_text_transformed(x + _w, y - _w, _idiot_text, 2, 2, 0);
	draw_text_transformed(x, y + _w, _idiot_text, 2, 2, 0);
	draw_text_transformed(x, y - _w, _idiot_text, 2, 2, 0);
	draw_set_color(make_color_rgb(199, 185, 215));
	draw_text_transformed(x, y, _idiot_text, 2, 2, 0);
}

draw_set_halign(fa_left);
draw_set_valign(fa_top);
