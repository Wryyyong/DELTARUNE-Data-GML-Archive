var do_turn = true;

with (trashy_marker) {
	if (counter == 2)
		do_turn = false;
}

if (do_turn)
	turns++;

switch (turns % 3) {
	case 0:
		trashy_counter = scr_approach(trashy_counter, 2, 1);
		var _beam = false;

		with (trashy_marker) {
			if (counter == 2) {
				_beam = true;
				counter = 0;
				super_counter++;
			} else {
				counter++;
			}
		}

		if (_beam) {
			with (trashy_marker) {
				if (super_counter == 2)
					other.myattackchoice = 4;
				else
					other.myattackchoice = 3;
			}
		} else {
			myattackchoice = 0;
		}

		break;

	case 1:
		ball_counter = scr_approach(ball_counter, 2, 1);
		myattackchoice = 1;
		break;

	case 2:
		nubert_counter = scr_approach(nubert_counter, 2, 1);
		myattackchoice = 2;
		break;
}

if (variable_instance_exists(id, "myself")) {
	if (global.mercymod[myself] >= 99)
		do_postturn = true;
}
