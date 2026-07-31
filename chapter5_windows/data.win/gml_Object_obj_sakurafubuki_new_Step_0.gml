if (transition_stage == 0 && instance_exists(obj_mainchara)) {
	if (global.flag[1410] != 0 || !instance_exists(obj_dw_garden_floradinnencounter)) {
		transition_stage = 2;
		finish_transition();
		rate = -4;
		pregen = true;
		view_visible[1] = false;
		exit;
	}

	rate = clamp(-5 + ((obj_mainchara.x - 300) / 100), -5, 4);

	if (rate > -1 && rate < 1)
		rate = 1;

	show_debug_message_concat(rate);

	if (rate >= 4) {
		transition_stage = 1;
		whirl_rate = 300;
		rate = -4;
	}
}

if (transition_stage == 1) {
	whirl_rate = scr_approach(whirl_rate, 0, 60);
	transition_line_speed += abs(lengthdir_x(whirl_accel, whirl_accel_angle));
	var _perc_prog_amount = 1 / (440 / transition_line_speed);

	if (transition_percent < 2)
		transition_percent += _perc_prog_amount;

	if (transition_percent >= 2) {
		transition_stage = 2;
		scr_flag_set(1410, 1);
		finish_transition();
		view_visible[1] = false;
		surface_free(surf_view1);
	}
}

if (transition_stage == 2) {
}

var _cx = camera_get_view_x(view_camera[0]);
var _cy = camera_get_view_y(view_camera[0]);
var _spread = 500;
var _spreadhalf = _spread * 0.5;
var _random = random(_spread);
part_emitter_region(ps, pe, (_cx + 740) - _spreadhalf, _cx + 740 + _spreadhalf, _cy - _spreadhalf, _cy + _spreadhalf + 50, 3, 0);
part_emitter_region(ps2, pe2, 740 - _spreadhalf, 740 + _spreadhalf, 0 - _spreadhalf, 0 + _spreadhalf + 50, 3, 0);
part_emitter_stream(ps, pe, pt_petal, rate);
part_emitter_stream(ps2, pe2, pt_petal_whirl, whirl_rate);

if (pregen) {
	pregen = false;

	repeat (240)
		part_system_update(ps);
}

line_x = 740;
line_x2 = 740 + _spread;
part_system_update(ps);
part_system_update(ps2);
