function scr_var_delay(arg0, arg1, arg2) {
	scr_script_delayed(scr_var, arg2, arg0, arg1);
}

function scr_var_delayed(arg0, arg1, arg2) {
	scr_script_delayed(scr_var, arg2, arg0, arg1);
}

function scr_delay_var(arg0, arg1, arg2) {
	scr_script_delayed(scr_var, arg2, arg0, arg1);
}

function scr_delay_var_until(arg0, arg1, arg2) {
	scr_script_delayed_until(scr_var, arg2, arg0, arg1);
}
