if (automatic) {
	auto_timer--;

	if (auto_timer <= 0) {
		auto_timer = auto_period_frames;
		open = !open;
	}
}

var _open_was = open_amount;

if (open)
	open_amount = min(open_amount + (1 / open_time_frames), 1);
else
	open_amount = max(open_amount - (1 / open_time_frames), 0);

if (open_ease_mode == 0)
	open_amount_eased = open_amount;

if (open_ease_mode == 1) {
	if (open)
		open_amount_eased = animcurve_channel_evaluate(ease_curve_open, open_amount);
	else
		open_amount_eased = animcurve_channel_evaluate(ease_curve_close, open_amount);
}

if (_open_was != 1 && _open_was != 0 && open_amount == open) {
	if (open)
		func_on_open();
	else
		func_on_closed();
}

x_off = lerp(0, x_max, open_amount_eased);
y_off = lerp(0, y_max, open_amount_eased);
