function scr_progress(arg0, arg1, arg2, arg3, arg4) {
	return clamp(arg3 + (((arg0 - arg1) / (arg2 - arg1)) * (arg4 - arg3)), arg3, arg4);
}

function scr_xprog(arg0, arg1, arg2, arg3 = false) {
	var _progress = 0;

	if ((arg2 - arg1) != 0) {
		if (arg3)
			_progress = clamp((arg0 - arg1) / (arg2 - arg1), 0, 1);
		else
			_progress = (arg0 - arg1) / (arg2 - arg1);

		return _progress;
	}
}
