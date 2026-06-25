if (held) {
	sprite_index = spr_dw_cliff_bunnyfarm_bunnyidle;
	image_index += 0.16666666666666666;
	x = obj_mainchara.x + 6;
	var off = 0;

	if (obj_mainchara.image_index == 1 || obj_mainchara.image_index == 3)
		off = 2;

	y = (obj_mainchara.y - 18) + off;
	depth = obj_mainchara.depth - 1;
	var climbtrigged = false;

	with (obj_climbstarter) {
		if (con != 0)
			climbtrigged = true;
	}

	if ((button1_p() && global.interact == 0) || climbtrigged) {
		var canthrow = true;

		with (obj_dw_cliff_bunnyfarm) {
			with (farmer) {
				if (myinteract != 0)
					canthrow = false;
			}

			with (peachessign) {
				if (myinteract != 0)
					canthrow = false;
			}
		}

		if (canthrow) {
			with (scr_marker_centered_frominstance(id)) {
				snd_play(snd_wing, undefined, 1.2);
				var snd = snd_play(snd_fall, 0.7, 0.8);
				snd_volume(snd, 0, 12);
				vspeed = -4;

				if (global.facing == 1)
					hspeed = 4 + (right_h() * 4);

				if (global.facing == 3)
					hspeed = -4 - (left_h() * 4);

				if (global.facing == 0)
					vspeed = -6;

				image_speed = 0.25;
				gravity = 1;
				depth = 5000;
				amdoom = false;
				upwards = false;

				if (global.facing == 2) {
					upwards = true;
					image_alpha = 2;
					scr_depth();
					ymax = obj_mainchara.bbox_bottom - 20;
				}

				step_func = function() {
					if (upwards) {
						if (y > (ymax - 4)) {
							if (!amdoom) {
								amdoom = true;
								y = ymax;
								hspeed = 0;
								vspeed = 0;
								gravity = 0;
								snd_play(snd_wing);
								scr_lerpvar("image_alpha", image_alpha, 0, 15);
								scr_doom(id, 15);
							}
						}
					}

					image_angle -= ((abs(vspeed) + abs(hspeed)) * sign(hspeed) * 2);

					if (y > (cameray() + 480 + 60))
						instance_destroy();
				};
			}

			scr_doom(id, 2);
			x = room_width * 4;
			held = false;
			con = 4;
			buffer = 4;
		}
	}
}
