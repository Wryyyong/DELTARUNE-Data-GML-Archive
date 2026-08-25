if (!drown) {
	var check_drown = false;

	if (!instance_exists(obj_mainchara_dash) || !dash_across)
		check_drown = true;

	if (overworld_solid && i_ex(obj_mainchara))
		block.y = bbox_top;
	else
		block.y = -100000;

	if (i_ex(obj_mainchara) && !check_drown && (current_time % 10) == 0) {
		var _player = 1200;

		with (scr_vfx_above(7978)) {
			x = _player.x + (_player.sprite_width / 2);
			y = _player.bbox_bottom - 32;
			die_animend = 1;
		}
	}
}
