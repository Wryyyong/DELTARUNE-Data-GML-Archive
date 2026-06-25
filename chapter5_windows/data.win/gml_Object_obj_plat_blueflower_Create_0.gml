scr_platswap_init();
con = 0;
timer = 0;
has_coin = true;
alarm[1] = 1;
sprite_index = spr_stomp_flower_blue;

if (is_yellow)
	sprite_index = spr_stomp_flower_yellow;

if (image_xscale >= 3) {
	sprite_index = spr_stomp_flower_blue_big;

	if (is_yellow)
		sprite_index = spr_stomp_flower_yellow_big;

	has_coin = 3;
	scr_darksize();
}

image_speed = choose(0.15, 0.2, 0.25);
was_colliding = false;
