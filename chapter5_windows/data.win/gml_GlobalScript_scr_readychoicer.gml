function scr_readychoicer(arg0 = "", arg1 = "", arg2 = "", arg3 = "", arg4 = -1, arg5 = -1) {
	global.msc = -99;
	global.choice = -1;
	global.choicemsg = [arg0, arg1, arg2, arg3];
	var count = 2;

	if (arg2 != "")
		count++;

	if (arg3 != "")
		count++;

	var chooseString = "\\C" + string(count);

	if (arg4 == -1 && instance_exists(obj_cutscene_master))
		arg4 = true;

	if (arg5) {
		if (arg4)
			c_msgset(0, chooseString);
		else
			msgset(0, chooseString);
	} else if (arg4) {
		c_msgnext(chooseString);
	} else {
		msgnext(chooseString);
	}
}
