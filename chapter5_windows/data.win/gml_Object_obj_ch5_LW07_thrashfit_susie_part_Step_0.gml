if (_flag < 0)
	exit;

if (_sprite_index != scr_flag_get(_flag)) {
	if (scr_flag_get(_flag) == _prev_index)
		scroll_left();
	else
		scroll_right();

	_sprite_index = scr_flag_get(_flag);
}
