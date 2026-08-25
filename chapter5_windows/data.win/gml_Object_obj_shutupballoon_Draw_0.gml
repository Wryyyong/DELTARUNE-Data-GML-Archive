draw_set_color(c_white);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
scr_84_set_draw_font("mainbig");
var _x = -2 + irandom(4);
var _y = -2 + irandom(4);

if (global.lang == "ja") {
	_x = irandom(2);
	var __x = (x - 86) + _x;
	var __y = y + 0 + _y;
	draw_sprite_ext(spr_battleblcon_parts, 4, __x + 324, __y + 34, 1, 2, 0, c_white, 1);
	draw_set_color(c_white);
	draw_rectangle(__x - 10, __y - 5, __x + 315, (__y + 72) - 5, false);
	draw_rectangle(__x - 5, __y - 10, (__x + 315) - 5, __y + 72, false);
	_x += 6;
	_y -= 8;
} else {
	draw_sprite_ext(sprite_index, 0, (x - 90) + _x, y + _y, 2.3, 1, 0, c_white, 1);
}

draw_set_color(c_black);
draw_text_transformed(x + 65 + _x, y + 43 + _y, stringsetloc("SHUT UP!!!", "obj_shutupballoon_slash_Draw_0_gml_10_0"), 2, 2, 0);
draw_set_color(c_white);
timer++;

if (timer == 30)
	instance_destroy();

draw_set_halign(fa_left);
draw_set_valign(fa_top);
