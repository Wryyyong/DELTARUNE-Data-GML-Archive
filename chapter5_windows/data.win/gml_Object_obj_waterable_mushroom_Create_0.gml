event_inherited();
scr_platswap_init();
image_speed = 0;
con = 0;

water = function() {
	con = max(con, 1);
	sprite_index = spr_facade_diner_stool;
};
