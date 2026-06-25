event_inherited();
scr_platswap_init();
performs_culling_checks = true;
cull_buffer = 100;
image_speed = 0;
con = 0;
waterable = true;

if (i_ex(obj_dw_garden_flowerygardening))
	waterable = false;

water = function() {
	if (con == 0 && waterable) {
		on_water();
		scr_script_delayed(function() {
			if (instance_exists(obj_dw_garden_wateringcan_aqua))
				snd_play(choose(snd_pluey_1, snd_pluey_2, snd_pluey_3, snd_pluey_4, snd_pluey_5, snd_pluey_6, snd_pluey_7), random_range(0.3, 0.4), 1);
		}, irandom_range(4, 24));
		con = max(con, 1);
	}
};

get_waterable = function() {
	return con == 0 && waterable;
};
