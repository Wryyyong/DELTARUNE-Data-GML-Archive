if (!surface_exists(darkness_surf))
	darkness_surf = surface_create(camerawidth(), cameraheight());

if (!init)
	exit;

trackpos = obj_rhythmgame.trackpos;
var _pitch = rhythm.pitch;
lantern_con = 1;

if (pumpkin_cap == 0 && trackpos >= 20.4)
	pumpkin_cap = 1;

if (pumpkin_cap == 1 && trackpos >= 58.76)
	pumpkin_cap = 2;

if (pumpkin_cap == 2 && trackpos >= 97.19)
	pumpkin_cap = 3;

if (trackpos >= 20.4) {
	var jackocount = 0;
	var _beat = rhythm.notespacing * 6;
	var lantern_index = (((rhythm.trackpos - rhythm.bpm_time[rhythm.bpm_index]) % _beat) / _beat) * 17;

	if (lantern_con == 1) {
		if (lantern_timer > 768)
			lantern_timer -= 128;

		repeat (6) {
			draw_sprite_ext(spr_dancing_lantern, lantern_index, (camerax() + camerawidth() + (jackocount * 128)) - lantern_timer, cameray() + 424, 2, 2, 0, c_white, 1);
			jackocount++;
		}

		if (rhythm.fame >= 12000)
			pumpkin_power = scr_movetowards(pumpkin_power, 1, 0.05 * _pitch);
		else
			pumpkin_power = scr_movetowards(pumpkin_power, 0, 0.05 * _pitch);

		if (pumpkin_power > 0) {
			jackocount = 0;

			repeat (6) {
				draw_sprite_ext(spr_dancing_lantern, lantern_index, ((camerax() + camerawidth() + (jackocount * 128)) - lantern_timer) + 64, cameray() + 424, 2, 2, 0, c_white, pumpkin_power);
				jackocount++;
			}
		}

		if (!obj_rhythmgame.paused)
			lantern_timer += _pitch;
	}
}

last_pitch = rhythm.pitch;
depth = obj_rhythmgame.depth - 1;

with (obj_rhythmgame) {
	var _inv_ease = chart_ease - 1;
	draw_set_font(fnt_main);
	draw_set_halign(fa_left);
	draw_set_valign(fa_bottom);
	draw_set_color(note_color[0]);
	draw_text_outline(x + 110 + (300 * _inv_ease), y + 467, stringsetloc("SCORE", "obj_rhythmgame_slash_Draw_0_gml_227_0_b"), 0);
	draw_set_font(fnt_mainbig);
	draw_text_outline(x + 20 + (200 * _inv_ease), y + 470, string_format_zero(points + hold_score, 6, 0), 0);
	draw_set_font(fnt_main);
	draw_set_color(note_color[1]);
	draw_set_halign(fa_right);
	draw_text_outline((x + 530) - (300 * _inv_ease), y + 467, stringsetloc("MAX COMBO", "obj_rhythmgame_slash_Draw_0_gml_234_0"), 0);
	draw_set_font(fnt_mainbig);
	draw_text_outline((x + 620) - (200 * _inv_ease), y + 470, string_format_zero(max_combo, 6, 0), 0);
}
