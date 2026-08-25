if (global.interact == 3)
	exit;

event_inherited();
var _player = 1200;

if (!instance_exists(_player)) {
	_player = 912;

	if (!instance_exists(_player))
		_player = 956;
}

global.marker_lerpX = -4;
var _h = abs(bbox_bottom - y);
global.marker_lerpY = (_player.y - y) / _h;

if (global.pause_plat) {
	global.plat_hspeed = lengthdir_x(_player.paused_spd, _player.paused_dir);
	global.plat_vspeed = lengthdir_y(_player.paused_spd, _player.paused_dir);
} else {
	global.plat_hspeed = _player.hspeed;
	global.plat_vspeed = _player.vspeed;
}
