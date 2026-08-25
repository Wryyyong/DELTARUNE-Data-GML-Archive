with (obj_plat_enm_yellow_punishmentgun) {
	var cx = camerax();
	var cy = cameray();
	var hp_bar_x = cx + 60;
	var hp_bar_y = cy + 30;
	draw_set_font(scr_84_get_font("mainbig"));
	var x_offset = 0;

	if (global.lang == "ja")
		x_offset = 30;

	var meter_bar_x = cx + 60 + x_offset;
	var meter_bar_y = cy + 30;
	draw_set_color(c_yellow);
	var chargetext = stringsetloc("CHARGE", "obj_plat_punishmentgun_ui_slash_Draw_0_gml_16_0");
	draw_text(meter_bar_x - 28 - x_offset, meter_bar_y - 6, chargetext);
	draw_sprite_ext(spr_pxwhite, 0, meter_bar_x + 60, meter_bar_y, 104, 22, 0, merge_color(c_yellow, c_black, 0.5), 1);
	draw_sprite_ext(spr_pxwhite, 0, meter_bar_x + 60 + 2, meter_bar_y + 2, 100 * clamp01(ease_out_quad(charge_seconds / (charge_maxseconds * 3.4), 0, 1, 1)) * 2, 18, 0, c_yellow, 1);
	draw_set_color(c_white);
}
