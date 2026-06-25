event_inherited();
can_open = true;

on_open = function() {
	var angle = 0;
	var amount = 8;

	repeat (amount) {
		with (instance_create(x + 60, y + 120, obj_plat_bulletred)) {
			speed = 9;
			direction = angle;
		}

		angle += (360 / amount);
	}
};

on_close = function() {
};
