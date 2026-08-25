var _player = 910;

if (!instance_exists(_player))
	exit;
else
	_player = _player.id;

if (!instance_exists(_player))
	exit;

if (global.pause_plat)
	image_index = 0;

if (instance_exists(obj_dw_flowerydash)) {
	sprite_index = spr_orangeheart;
	var _alph = 1;

	if (_alph > 0 && _player.jumphovering)
		scr_draw_outline(2, 16777215, _alph);

	draw_self();
} else {
	var _alph = 1;

	if (_alph > 0 && _player.jumphovering)
		scr_draw_outline(2, 16777215, _alph);

	draw_self();
}
