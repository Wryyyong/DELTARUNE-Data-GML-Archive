var _cx = 0;
var _cy = 0;
var _spread = 500;
var _spreadhalf = _spread * 0.5;
var _random = random(_spread);
part_emitter_region(ps, pe, (_cx + 740) - _spreadhalf, _cx + 740 + _spreadhalf, _cy - _spreadhalf, _cy + _spreadhalf + 50, 3, 0);
part_emitter_stream(ps, pe, pt_petal, rate);

if (pregen) {
	pregen = false;

	repeat (240)
		part_system_update(ps);
}
