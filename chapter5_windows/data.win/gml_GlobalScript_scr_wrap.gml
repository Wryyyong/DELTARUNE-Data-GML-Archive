function scr_wrap(arg0, arg1, arg2) {
	if ((arg0 % 1) == 0) {
		while (arg0 > arg2 || arg0 < arg1) {
			if (arg0 > arg2) {
				arg0 = (arg1 + arg0) - arg2 - 1;
			} else if (arg0 < arg1) {
				arg0 = ((arg2 + arg0) - arg1) + 1;
			} else {
			}
		}

		return arg0;
	} else {
		var _old = argument[0] + 1;

		while (arg0 != _old) {
			_old = arg0;

			if (arg0 < arg1) {
				arg0 = arg2 - (arg1 - arg0);
			} else if (arg0 > arg2) {
				arg0 = arg1 + (arg0 - arg2);
			} else {
			}
		}

		return arg0;
	}
}
