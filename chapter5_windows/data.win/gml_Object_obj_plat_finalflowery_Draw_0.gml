var t = current_time * 0.035 * 2;
var _col = make_color_hsv(((hsvslider / 14) * 255) % 255, 255, 255);
var xxx = predraw_x + ghost_offset_x;
var yyy = predraw_y + ghost_offset_y;
shader_replace_simple_set_hook(18);
shader_set_uniform_f(u_alpha, 0.5);
shader_set_uniform_f(u_patternangle, 90);
shader_set_uniform_f(u_patterncount, 3);
shader_set_uniform_f(u_time, 0.033 * t, 0.333 + (0.333 * t), 0.666 + (0.333 * t));
shader_set_uniform_f(u_holoangle, 0);
shader_replace_simple_reset_hook();

if (subcon != 3) {
	var tt = t * 0.1;
	ghost_green_offset = sin((tt * 0.6) + 0.1) * 6;
	ghost_aqua_offset = sin((tt * 1.8) + 0.4) * 6;
	ghost_yellow_offset = sin((tt * 0.8) + 2.1) * 6;
	ghost_seth_offset = sin((tt * 1.1) + 0.9) * 6;
	ghost_blue_offset = sin((tt * 0.8) + 2.1) * 6;
	ghost_orange_offset = sin((tt * 1.3) + 1.6) * 6;
}

if (final_jarona_ghost_state > 0) {
	var jarlerp = 0;

	if (final_jarona_ghost_state > 1) {
		jarlerp = clamp01(final_jarona_ghost_state - 1);
		draw_ghost(3975, 6967, ((xxx + 36) - (10 * jarlerp)) + ghost_green_offset, yyy - 6, 7864183, jarlerp, _col);
	}

	jarlerp = clamp01(final_jarona_ghost_state);
	draw_ghost(2515, 7409, ((xxx + 4) - (10 * jarlerp)) + ghost_aqua_offset, yyy + 12, 16777079, jarlerp, _col);

	if (final_jarona_ghost_state > 2) {
		jarlerp = clamp01(final_jarona_ghost_state - 2);
		draw_ghost(1494, 996, ((xxx + 92) - (10 * jarlerp)) + ghost_yellow_offset, yyy + 20, 7864319, jarlerp, _col);
	}
}

scr_draw_outline(2, _col, 1);
image_alpha = 0.8;
draw_self();
image_alpha = 1;
shader_replace_simple_set_hook(18);
draw_set_blend_mode(bm_add);
draw_self();
draw_set_blend_mode(bm_normal);
shader_replace_simple_reset_hook();

if (final_jarona_ghost_state > 0) {
	var jarlerp = 0;

	if (final_jarona_ghost_state > 2) {
		jarlerp = clamp01(final_jarona_ghost_state - 2);
		draw_ghost(6153, 2125, ((xxx + 152) - (10 * jarlerp)) + ghost_blue_offset, yyy + 20, 16742263, jarlerp, _col);
	}

	jarlerp = clamp01(final_jarona_ghost_state);
	draw_ghost(7779, 4120, ((xxx + 80) - (10 * jarlerp)) + ghost_seth_offset, yyy + 52, 16742399, jarlerp, _col);

	if (final_jarona_ghost_state > 1) {
		jarlerp = clamp01(final_jarona_ghost_state - 1);
		draw_ghost(2981, 1877, ((xxx + 56) - (10 * jarlerp)) + ghost_orange_offset, yyy + 86, 7829503, jarlerp, _col);
	}
}

if (con == 4)
	draw_sprite_ext(spr_omegaflowery_heart, 0, heart_x, heart_y, 1, 1, 0, c_white, 1);

if (bookcon == 1) {
	var book_x = (obj_plat_player.x - 180) + (120 * ease_out_quad(clamp01(booktimer / 20), 0, 1, 1));
	var book_y = obj_plat_player.y - 60;

	if (booktimer <= 20)
		draw_sprite_ext(spr_omegaflowery_book, 0, book_x, book_y, 2, 2, 0, c_white, 1);

	if (booktimer == 20) {
		snd_play(snd_impact);
		instance_create(x, y, obj_shake);
	}

	if (booktimer > 20 && booktimer < 24)
		draw_sprite_ext(spr_omegaflowery_book, 1, book_x, book_y, 2, 2, 0, c_white, 1);

	if (booktimer >= 24)
		draw_sprite_ext(spr_omegaflowery_book, 2, book_x, book_y, 2, 2, 0, c_white, 1);

	if (booktimer >= 30 && !i_ex(obj_dialoguer_plat)) {
		book_x = -180;
		booktimer = 0;
		bookcon = 0;
	}

	obj_plat_player.visible = booktimer < 20;
}
