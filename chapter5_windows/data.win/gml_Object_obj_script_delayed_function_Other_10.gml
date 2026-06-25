if (i_ex(target)) {
	if (!is_method(script)) {
		target.__scipt = script;

		for (i = 0; i < 10; i++)
			target.__scipt_arg[i] = script_arg[i];

		if (arg_count == 0) {
			with (target)
				script_execute(__scipt);
		}

		if (arg_count == 1) {
			with (target)
				script_execute(__scipt, __scipt_arg[0]);
		}

		if (arg_count == 2) {
			with (target)
				script_execute(__scipt, __scipt_arg[0], __scipt_arg[1]);
		}

		if (arg_count == 3) {
			with (target)
				script_execute(__scipt, __scipt_arg[0], __scipt_arg[1], __scipt_arg[2]);
		}

		if (arg_count == 4) {
			with (target)
				script_execute(__scipt, __scipt_arg[0], __scipt_arg[1], __scipt_arg[2], __scipt_arg[3]);
		}

		if (arg_count == 5) {
			with (target)
				script_execute(__scipt, __scipt_arg[0], __scipt_arg[1], __scipt_arg[2], __scipt_arg[3], __scipt_arg[4]);
		}

		if (arg_count == 6) {
			with (target)
				script_execute(__scipt, __scipt_arg[0], __scipt_arg[1], __scipt_arg[2], __scipt_arg[3], __scipt_arg[4], __scipt_arg[5]);
		}

		if (arg_count == 7) {
			with (target)
				script_execute(__scipt, __scipt_arg[0], __scipt_arg[1], __scipt_arg[2], __scipt_arg[3], __scipt_arg[4], __scipt_arg[5], __scipt_arg[6]);
		}

		if (arg_count == 8) {
			with (target)
				script_execute(__scipt, __scipt_arg[0], __scipt_arg[1], __scipt_arg[2], __scipt_arg[3], __scipt_arg[4], __scipt_arg[5], __scipt_arg[6], __scipt_arg[7]);
		}

		if (arg_count == 9) {
			with (target)
				script_execute(__scipt, __scipt_arg[0], __scipt_arg[1], __scipt_arg[2], __scipt_arg[3], __scipt_arg[4], __scipt_arg[5], __scipt_arg[6], __scipt_arg[7], __scipt_arg[8]);
		}

		if (arg_count == 10) {
			with (target)
				script_execute(__scipt, __scipt_arg[0], __scipt_arg[1], __scipt_arg[2], __scipt_arg[3], __scipt_arg[4], __scipt_arg[5], __scipt_arg[6], __scipt_arg[7], __scipt_arg[8], __scipt_arg[9]);
		}
	} else {
		with (target) {
			var _copyfunc = other.script;

			switch (other.arg_count) {
				case 0:
					_copyfunc();
					break;

				case 1:
					_copyfunc(other.script_arg[0]);
					break;

				case 2:
					_copyfunc(other.script_arg[0], other.script_arg[1]);
					break;

				case 3:
					_copyfunc(other.script_arg[0], other.script_arg[1], other.script_arg[2]);
					break;

				case 4:
					_copyfunc(other.script_arg[0], other.script_arg[1], other.script_arg[2], other.script_arg[3]);
					break;

				case 5:
					_copyfunc(other.script_arg[0], other.script_arg[1], other.script_arg[2], other.script_arg[3], other.script_arg[4]);
					break;

				case 6:
					_copyfunc(other.script_arg[0], other.script_arg[1], other.script_arg[2], other.script_arg[3], other.script_arg[4], other.script_arg[5]);
					break;

				case 7:
					_copyfunc(other.script_arg[0], other.script_arg[1], other.script_arg[2], other.script_arg[3], other.script_arg[4], other.script_arg[5], other.script_arg[6]);
					break;

				case 8:
					_copyfunc(other.script_arg[0], other.script_arg[1], other.script_arg[2], other.script_arg[3], other.script_arg[4], other.script_arg[5], other.script_arg[6], other.script_arg[7]);
					break;

				case 9:
					_copyfunc(other.script_arg[0], other.script_arg[1], other.script_arg[2], other.script_arg[3], other.script_arg[4], other.script_arg[5], other.script_arg[6], other.script_arg[7], other.script_arg[8]);
					break;

				case 10:
					_copyfunc(other.script_arg[0], other.script_arg[1], other.script_arg[2], other.script_arg[3], other.script_arg[4], other.script_arg[5], other.script_arg[6], other.script_arg[7], other.script_arg[8], other.script_arg[9]);
					break;
			}
		}
	}
}
