if ((follow_mode && state == 1) || stillflying || (takeoff_mode == true && state == 2)) {
	tick++;

	if (tick > 3) {
		tick = 0;

		if (frame == 4)
			frame = 3;
		else
			frame = 4;
	}

	draw_sprite_ext(mainsprite, frame, x, y, image_xscale, image_yscale, image_angle, c_white, image_alpha);
} else {
	draw_sprite_ext(mainsprite, 0, x, y, image_xscale, image_yscale, image_angle, c_white, image_alpha);
}

if (simple_mode)
	draw_sprite_ext(spr_glowpuzzletimer_button, (cutscene_mode == 0 && state == 0) ? 0 : 1, x, y, image_xscale, image_yscale, image_angle, c_white, image_alpha);

var _failtimer_in_seconds = failtimer / 30;
var _ones = floor(_failtimer_in_seconds % 10);
var _tens = _failtimer_in_seconds div 10;
var _failtimer_ms = frac(_failtimer_in_seconds) * 100;
var _frac1 = _failtimer_ms div 10;
var _frac2 = _failtimer_ms % 10;

if (state == 0.5) {
	var _alpha = 1;
	var _digitcol = 16777215;
	draw_sprite_ext(spr_timer_digits, 10 + startuptime, x + (20 * image_xscale), y - (5 * image_yscale), image_xscale, image_yscale, image_angle, _digitcol, _alpha);
}

if (state == 1 || showfinaltime > 0 || cutscene_mode == 1) {
	var _alpha = (showfinaltime > 0) ? (1 - floor((showfinaltime / 15) % 2)) : 1;
	var _digitcol = 16777215;
	draw_sprite_ext(mainsprite, 1, x, y, image_xscale, image_yscale, image_angle, _digitcol, _alpha);
	draw_sprite_ext(spr_timer_digits, _ones, x - (2 * image_xscale), y - (5 * image_yscale), image_xscale, image_yscale, image_angle, _digitcol, _alpha);

	if (_tens > 0)
		draw_sprite_ext(spr_timer_digits, 10 + _tens, x - (2 * image_xscale), y - (5 * image_yscale), image_xscale, image_yscale, image_angle, _digitcol, _alpha);

	draw_sprite_ext(spr_timer_digits, 10 + _frac1, x + (20 * image_xscale), y - (5 * image_yscale), image_xscale, image_yscale, image_angle, _digitcol, _alpha);

	if (cutscene_mode == 0)
		showfinaltime--;
}

if (bonus_alpha > 0 && !simple_mode) {
	_ones = floor(bonus_time % 10);
	_tens = bonus_time div 10;
	var _ms = frac(bonus_time) * 100;
	_frac1 = _ms div 10;
	_frac2 = _ms % 10;
	draw_sprite_ext(mainsprite, 2, x, y, image_xscale, image_yscale, image_angle, bonus_col, bonus_alpha);
	draw_sprite_ext(spr_timer_smalldigits, _ones, x, y, image_xscale, image_yscale, image_angle, bonus_col, bonus_alpha);

	if (_tens > 0)
		draw_sprite_ext(spr_timer_smalldigits, _tens, x - (image_xscale * 4), y, image_xscale, image_yscale, image_angle, bonus_col, bonus_alpha);

	draw_sprite_ext(spr_timer_smalldigits, _frac1, x + (image_xscale * 6), y, image_xscale, image_yscale, image_angle, bonus_col, bonus_alpha);
	bonus_alpha -= 0.025;
}
