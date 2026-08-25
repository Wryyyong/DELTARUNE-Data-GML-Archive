if (global.interact == 3)
	exit;

event_inherited();
var _player = 1200;

if (!instance_exists(_player)) {
	_player = 912;

	if (!instance_exists(_player))
		_player = 956;
}

var _w = abs(bbox_right - x);
global.marker_lerpX = (_player.x - x) / _w;
global.marker_lerpY = -4;

if (global.pause_plat) {
	global.plat_hspeed = lengthdir_x(_player.paused_spd, _player.paused_dir);
	global.plat_vspeed = lengthdir_y(_player.paused_spd, _player.paused_dir);
} else {
	global.plat_hspeed = _player.hspeed;
	global.plat_vspeed = _player.vspeed;
}

with (obj_plat_player)
	door_direction = 0;
