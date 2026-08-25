if (!_is_active) {
	if (_sprite.image_alpha > 0)
		_sprite.image_alpha = scr_movetowards(_sprite.image_alpha, 0, 0.1);

	exit;
}

_siner += 0.1;
_sprite.image_alpha = sin(_siner) * 0.5;
