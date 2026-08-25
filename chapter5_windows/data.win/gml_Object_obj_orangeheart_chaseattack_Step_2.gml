enum UnknownEnum {
	Value_0,
	Value_1
}

if (state == UnknownEnum.Value_0) {
	var controller = 743;

	if (!controller.hitstop) {
		myspeed = scr_approach(myspeed, mymaxspeed, 0.5);
		var _fakecamxspeed;

		with (obj_debug_orangeheartcontroller) {
			var _add;

			if (fakecamxspeedadditional > 0)
				_add = fakecamxspeedadditional * 0.35;
			else
				_add = fakecamxspeedadditional * 0.5;

			_fakecamxspeed = (-16 - ((abs(fakecamxspeedbase) - 16) * 0.15)) + _add;
		}

		x += (myspeed - abs(_fakecamxspeed));
		x = max(x, camerax() - 20);
	}
}

if (state == UnknownEnum.Value_1) {
}
