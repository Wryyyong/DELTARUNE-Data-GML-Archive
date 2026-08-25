with (_marker) {
	scr_depth();
	depth += 1190;
}

_interactable.x = _marker.x - (sprite_get_width(_sprite) / 2);

if (_name == "winglade")
	_interactable.y = _marker.y - sprite_get_height(_sprite);
else if (_name == "mauswheel")
	_interactable.y = _marker.y - sprite_get_height(_sprite) - 20;
else if (_name == "poppup")
	_interactable.y = _marker.y - 40;
else if (_name == "car")
	_interactable.y = _marker.y - 40;
else
	_interactable.y = _marker.y - (sprite_get_height(_sprite) * 2);

if (!_race_active)
	exit;

_marker.x = scr_movetowards(_marker.x, _race_points[_target_index].x, _race_speed);
_marker.y = scr_movetowards(_marker.y, _race_points[_target_index].y, _race_speed);

if (abs(point_distance(_marker.x, _marker.y, _race_points[_target_index].x, _race_points[_target_index].y)) < 2)
	change_target();
