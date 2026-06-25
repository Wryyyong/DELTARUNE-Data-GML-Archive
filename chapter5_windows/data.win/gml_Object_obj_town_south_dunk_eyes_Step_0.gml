if (!i_ex(obj_mainchara))
	exit;

if (((x + 39) - obj_mainchara.x) >= 60)
	_anim_index = 0;

if (((x + 39) - obj_mainchara.x) <= 30)
	_anim_index = 1;

if (((x + 39) - obj_mainchara.x) <= -4)
	_anim_index = 2;

if (((x + 39) - obj_mainchara.x) <= -35)
	_anim_index = 3;

if (((x + 39) - obj_mainchara.x) <= -60)
	_anim_index = 4;
