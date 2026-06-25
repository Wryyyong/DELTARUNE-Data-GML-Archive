if (_throw) {
	_throw_timer++;

	if (_throw_timer == 1) {
		vspeed = -22;
		hspeed = -4;
		gravity = 1;
		scr_lerpvar("image_angle", 0, 1280, 24);
	}

	if (_throw_timer == 25) {
		vspeed = 0;
		hspeed = 0;
		gravity = 0;
		_throw = false;
		_thrown = true;
	}
}

if (!_thrown)
	exit;

x = scr_movetowards(x, x + (40 * _direction), 0.2);
y = scr_movetowards(y, room_height * _direction_y, 0.2);
image_angle += (1 * _direction);

if (place_meeting(x, y, _bounce_trigger_left))
	_direction = 1;
else if (place_meeting(x, y, _bounce_trigger_right) || place_meeting(x, y, _bounce_trigger_corner))
	_direction = -1;

if (place_meeting(x, y, _bounce_trigger_top) || place_meeting(x, y, _bounce_trigger_top_corner))
	_direction_y = 1;
else if (place_meeting(x, y, _bounce_trigger_bottom))
	_direction_y = -1;
