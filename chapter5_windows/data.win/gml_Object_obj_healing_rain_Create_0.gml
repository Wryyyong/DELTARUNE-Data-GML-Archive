var _worried = false;

with (obj_yellow_enemy) {
	if (global.monsterhp[myself] == 1)
		_worried = true;
}

x = camerax() + 530;
y = cameray() + 146 + (_worried * 40);

if (_worried)
	sprite_index = spr_blue_cloud_worried;
else
	sprite_index = spr_blue_cloud;

image_xscale = 0;
image_yscale = 0;
visible = true;
timer = 0;
con = 0;
heal_lerp = -1;
