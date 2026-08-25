event_inherited();
scr_platswap_init();
image_speed = 0;
con = 0;

water = function() {
	con = max(con, 1);
};

get_waterable = function() {
	return con == 0;
};
