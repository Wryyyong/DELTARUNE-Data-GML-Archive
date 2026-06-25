draw_self();

if (image_angle == 270) {
	var _xx1 = 0;
	var _color;

	if (audience_hater == 0) {
		_color = 13421772;
		var _jump = 10;
		var _popout = audience_popout;
	} else {
		_color = 1118685;
		var _jump = 5;
		var _popout = hater_popout;

		if (_xx1 > 0)
			_xx1 += 6;
	}

	draw_sprite_ext(spr_dummyaudience, audience_hater, x, y, 1, 1, lengthdir_y(30, audience_angle) - 90, _color, 1);
	var _dir = (lengthdir_y(30, audience_y) + 45) - 90;
	draw_set_color(#FF6688);
	draw_line_width(x - 5, y + 4, (x - 5) + lengthdir_y(10, _dir), y + 4 + lengthdir_x(10, _dir), 3);
}

if (image_angle == 0) {
	var _color;

	if (audience_hater == 0) {
		_color = 13421772;
		var _jump = 10;
		var _popout = audience_popout;
	} else {
		_color = 1118685;
		var _jump = 5;
		var _popout = hater_popout;
	}

	draw_sprite_ext(spr_dummyaudience, audience_hater, x, y, 1, 1, lengthdir_y(30, audience_angle), _color, 1);
	var _dir = lengthdir_y(30, audience_y) + 45;
	draw_set_color(#FF6688);
	draw_line_width(x + 5, y + 4, x + 5 + lengthdir_x(10, _dir), y + 4 + lengthdir_y(10, _dir), 3);
}

if (image_angle == 90) {
	var _xx1 = 0;
	var _color;

	if (audience_hater == 0) {
		_color = 13421772;
		var _jump = 10;
		var _popout = audience_popout;
	} else {
		_color = 1118685;
		var _jump = 5;
		var _popout = hater_popout;

		if (_xx1 > 0)
			_xx1 += 6;
	}

	draw_sprite_ext(spr_dummyaudience, audience_hater, x, y, 1, 1, lengthdir_y(30, audience_angle) + 90, _color, 1);
	var _dir = lengthdir_y(30, audience_y) + 45 + 90;
	draw_set_color(#FF6688);
	draw_line_width(x + 5, y - 4, x + 5 + lengthdir_y(10, _dir), (y - 4) + lengthdir_x(10, _dir), 3);
}
