if (global.pause_plat)
	exit;

var _sinking = 0;
var _sink_xshake = 0;
var _player = instance_place(x, y - 10, obj_plat_player);

if (instance_exists(_player)) {
	if (_player.ground == id) {
		if (sink < sinkmax) {
			sink++;
			_sinking = 1;
		}

		y = ystart + sink;
		_sink_xshake = (2 * (sink % 2)) - 1;
	}
}

if (instance_exists(floortex)) {
	depth = 999999;

	if (_sinking) {
		var moveX = _sink_xshake;
		var moveY = 1;

		if (obj_platswap.transition_time <= 0)
			scr_floortex_shift_objects(floortex, moveX, moveY);
	}
}
