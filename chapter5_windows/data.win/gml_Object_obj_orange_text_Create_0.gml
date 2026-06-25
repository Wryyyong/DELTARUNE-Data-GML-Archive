init = 0;
mytext = "";
writer = -4;
text_surface = -4;
lasttext = "";
shake = 0;
can_exist_by_itself = false;
blendlerp = 0;

if (i_ex(obj_dialoguer) || i_ex(obj_dialoguer_plat))
	blendlerp = 1;

colblend = 4235519;
facelerp = -1;

if (instance_exists(obj_plat_player))
	depth = 3999;
