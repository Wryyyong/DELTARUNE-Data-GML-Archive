if (global.menuno == 0 && global.interact == 5) {
	con = 1;
	var cam = scr_getcam();
	draw_set_font(scr_84_get_font("main"));
	draw_set_halign(fa_left);
	draw_set_valign(fa_top);
	draw_set_color(c_white);
	draw_set_alpha(1);
	var x_anchor = cam.x + 236;
	var y_anchor = cam.y + 100;
	var _width = 266;
	var _height = 80;
	draw_sprite_ext(spr_pxwhite, 0, x_anchor - 16, y_anchor - 16, _width, _height, 0, c_black, 1);
	draw_sprite_ext(spr_pxwhite, 0, x_anchor - 16, y_anchor - 16, _width, 2, 0, c_white, 1);
	draw_sprite_ext(spr_pxwhite, 0, x_anchor - 16, ((y_anchor - 16) + _height) - 2, _width, 2, 0, c_white, 1);
	draw_sprite_ext(spr_pxwhite, 0, x_anchor - 16, y_anchor - 16, 2, _height, 0, c_white, 1);
	draw_sprite_ext(spr_pxwhite, 0, ((x_anchor - 16) + _width) - 2, y_anchor - 16, 2, _height, 0, c_white, 1);
	draw_text(x_anchor, y_anchor, writer_message);
	draw_sprite_ext(spr_smallface_a2, 0, x_anchor + 180, y_anchor, 1, 1, 0, c_white, 1);
} else if (con == 1) {
	instance_destroy();
}
