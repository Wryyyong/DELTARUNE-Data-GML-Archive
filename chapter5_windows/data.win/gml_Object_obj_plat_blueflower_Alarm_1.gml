if (instance_exists(obj_ch5_DWCL01) && global.flag[1886] > 0 && global.flag[1454] < 70) {
	con = 1;
	has_coin = 0;

	if (sprite_index == spr_stomp_flower_blue_big)
		sprite_index = spr_stomp_flower_blue_big_stomped;
	else if (sprite_index == spr_stomp_flower_yellow_big)
		sprite_index = spr_stomp_flower_yellow_big_stomped;
	else if (is_yellow)
		sprite_index = spr_stomp_flower_yellow_stomped;
	else
		sprite_index = spr_stomp_flower_blue_stomped;
}
