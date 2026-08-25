if (mybuffer < 10)
	mybuffer++;

if (mybuffer > 2) {
	if (active) {
		if (button2_p() || obj_shapepuzzle.goalHit) {
			snd_play(snd_wing);

			with (obj_shapepuzzle)
				inUse = false;

			active = false;
			image_index = 0;
			global.interact = obj_shapepuzzle.goalHit;
			global.facing = 0;

			with (myPiece)
				active = false;

			exit;
		}

		if (button1_p()) {
			snd_play_pitch(snd_item, 1.5);

			with (myPiece) {
				image_angle -= 90;
				x += lengthdir_x(sprite_width, image_angle + 90);
				y += lengthdir_y(sprite_width, image_angle + 90);
			}

			with (obj_shapepuzzle)
				goalCheck = true;
		}

		var _moveH = right_h() - left_h();
		var _moveV = down_h() - up_h();

		with (myPiece) {
			var _centerLength = sprite_width * (sqrt(2) / 2);

			if ((x + lengthdir_x(_centerLength, image_angle - 45) + (_moveH * other.moveAmount)) < 0 || (x + lengthdir_x(_centerLength, image_angle - 45) + (_moveH * other.moveAmount)) > 640)
				_moveH = 0;

			if ((y + lengthdir_y(_centerLength, image_angle - 45) + (_moveV * other.moveAmount)) < 200 || (y + lengthdir_y(_centerLength, image_angle - 45) + (_moveV * other.moveAmount)) > 480)
				_moveV = 0;
		}

		var _moveDir = point_direction(0, 0, _moveH, _moveV);

		if (_moveH == 0 && _moveV == 0) {
			holdDelay = 0;
			image_index = 0;
		} else {
			image_index = min(1 + round(_moveDir / 90), 4);

			if (--holdDelay <= 0) {
				snd_play_pitch(snd_menumove, 1.5);
				holdDelay = holdDelayMax;

				with (myPiece) {
					x += (_moveH * other.moveAmount);
					y += (_moveV * other.moveAmount);
				}

				with (obj_shapepuzzle)
					goalCheck = true;
			}
		}
	} else if (obj_shapepuzzle.goalHit) {
		if (image_index < 5)
			image_index = 5;
		else if (image_index < 8)
			image_index += 0.5;
	}
}
