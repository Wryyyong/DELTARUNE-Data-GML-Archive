if (!other.active)
	exit;

var _grazetpfactor = grazetpfactor;
var _grazetimefactor = grazetimefactor;

with (other) {
	var _pink_no_time_adjustment = false;

	if (i_ex(obj_pink_enemy)) {
		_pink_no_time_adjustment = true;

		if (obj_pink_enemy.myattackchoice == 1 && obj_pink_enemy.difficulty == 4)
			_pink_no_time_adjustment = false;

		if (obj_pink_enemy.myattackchoice == 4)
			_pink_no_time_adjustment = false;

		if (obj_pink_enemy.myattackchoice == 3 && obj_pink_enemy.difficulty == 0)
			_pink_no_time_adjustment = false;
	}

	if (global.inv < 0) {
		if (grazed == 1) {
			scr_tensionheal((grazepoints / 30) * _grazetpfactor);

			if (global.turntimer >= 10 && _pink_no_time_adjustment == false)
				global.turntimer -= ((timepoints / 30) * _grazetimefactor);

			with (obj_grazebox) {
				if (grazetimer >= 0 && grazetimer < 4)
					grazetimer = 3;

				if (grazetimer < 2)
					grazetimer = 2;
			}
		}

		if (grazed == 0) {
			grazed = 1;
			scr_tensionheal(grazepoints * _grazetpfactor);

			if (global.turntimer >= 10 && _pink_no_time_adjustment == false)
				global.turntimer -= (timepoints * _grazetimefactor);

			with (obj_battlecontroller)
				grazenoise = 1;

			with (obj_grazebox)
				grazetimer = 10;
		}
	}
}
