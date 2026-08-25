_opacity = scr_movetowards(_opacity, _opacity_target, 0.002);

if (!_finished) {
	if (_opacity >= 1) {
		_finished = true;

		with (_parent)
			trigger_event("whiteout_finished");
	}
}
