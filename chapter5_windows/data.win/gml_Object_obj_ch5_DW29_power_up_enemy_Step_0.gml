_timer++;

if (_end_sequence && i_ex(obj_ch5_DW29_power_up_flowery)) {
	x = lerp(x, obj_ch5_DW29_power_up_flowery.x, ease_in_back(clamp(_timer / 60, 0, 1), 0, 1, 1));
	y = lerp(y, obj_ch5_DW29_power_up_flowery.y, ease_in_back(clamp(_timer / 60, 0, 1), 0, 1, 1));

	if (_timer >= 40 && _timer < 50 && (_timer % 2) == 1)
		scr_afterimage_monochrome(merge_color(c_gray, c_white, 0.7), false);
}

if (!_hover_active)
	exit;

if (_modifier == 1)
	y = ystart + (sin(_timer / 6) * 6);
else
	y = ystart - (sin(_timer / 6) * 6);
