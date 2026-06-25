con = -1;
times_talked = scr_flag_get(1890);

call = function() {
	con = 10;
	scr_flag_set(1890, scr_flag_get(1890) + 1);
};
