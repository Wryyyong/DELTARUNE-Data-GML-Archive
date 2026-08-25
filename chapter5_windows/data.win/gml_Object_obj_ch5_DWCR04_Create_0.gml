plot_check_on = true;
plot_post = 40;
plot_flag = 1455;
turnofflayers("DEBUG");

if (scr_debug())
	scr_setparty(1, 1);

con = -1;
customcon = 0;
timer = 0;
init = 0;
waiting = false;

if (plot_check_on == false || scr_flag_get(plot_flag) < plot_post)
	con = 0;
else
	con = 999;
