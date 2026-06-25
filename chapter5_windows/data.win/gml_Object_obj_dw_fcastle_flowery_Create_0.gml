timer = 0;
con = 0;

if (global.plot < 490) {
	if (global.tempflag[98] == 1) {
		var gameover_event = instance_create(0, 0, obj_dw_fcastle_flowery_gameover);
	} else {
		global.tempflag[94] = scr_flag_get(1881);
		var dw29_event = instance_create(0, 0, obj_ch5_DW29);
	}
}
