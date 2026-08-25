enum UnknownEnum {
	Value_3 = 3
}

draw_set_color(merge_color(c_navy, c_white, 0.1));
draw_set_alpha(_bg_alpha);
var ja_offset = (global.lang == "ja") ? 20 : 0;
d_rectangle((camerax() + 40) - ja_offset, cameray() + 20, ((camerax() + view_wport[0]) - 40) + ja_offset, (cameray() + view_hport[0]) - 20, false);
draw_set_alpha(1);
draw_sprite_ext(scr_84_get_sprite("spr_thrashfit_header"), 0, _logo_x, cameray() + 60, 1, 1, 0, c_white, _logo_alpha);
scr_84_set_draw_font("mainbig");
draw_set_color(c_white);
draw_set_halign(fa_center);
draw_set_alpha(_header_text_alpha);
draw_text(_header_text_x, cameray() + 60 + 80, _header_text);
draw_set_alpha(1);
draw_set_alpha(_subheader_text_alpha);
draw_text(_subheader_text_x, cameray() + 60 + 80 + 80, _subheader_text);
draw_set_alpha(1);
draw_set_halign(fa_left);

if (_menu_state == UnknownEnum.Value_3) {
	scr_84_set_draw_font("mainbig");
	draw_set_color(c_white);
	draw_set_halign(fa_center);
	draw_set_alpha(1);
	draw_text(camerax() + (view_wport[0] / 2), cameray() + 60 + 80 + 80 + 80, string_hash_to_newline(_confirm_text));
	draw_set_halign(fa_left);
}
