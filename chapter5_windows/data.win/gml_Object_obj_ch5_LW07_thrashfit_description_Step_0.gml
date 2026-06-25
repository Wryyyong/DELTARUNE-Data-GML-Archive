if (!_enabled)
	exit;

if (scr_flag_get(_flag) != _text_index)
	_text_index = scr_flag_get(_flag);
