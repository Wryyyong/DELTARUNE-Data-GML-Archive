if (!i_ex(obj_pink_battlemovement))
	exit;

var _singing = singing;

with (obj_pink_battlemovement) {
	if (sprite_index == spr_pink_sing_idle && _singing)
		sprite_index = spr_pink_sing;
	else if (sprite_index == spr_pink_sing && !_singing)
		sprite_index = spr_pink_sing_idle;
}
