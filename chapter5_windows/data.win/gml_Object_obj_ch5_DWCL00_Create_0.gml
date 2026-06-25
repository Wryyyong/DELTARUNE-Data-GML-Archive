plot_check_on = true;
plot_flag = 1454;
plot_post = 5;
con = -1;
timer = 0;
init = 0;
turnofflayers("CUTSCENE");

if (scr_debug())
	scr_setparty(1, 1);

if (plot_check_on == false || scr_flag_get(plot_flag) < plot_post)
	con = 0;
else
	con = 999;
