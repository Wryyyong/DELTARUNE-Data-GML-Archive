with (kk.marker) {
	dance = function() {
		timer = 0;
		con = 1;

		with (scr_marker_fancy(x + 68 + (irandom_range(-6, 6) * 2), y + 10 + (irandom_range(-6, 6) * 2), 3163)) {
			image_alpha = 3;
			var xpos = right_h() - left_h();
			var ypos = down_h() - up_h();
			hspeed = random_range(0, 3) * sign(xpos);
			vspeed = random_range(-4, -5) + ypos;
			gravity = 0.25;

			step_func = function() {
				image_alpha *= 0.8;

				if (image_alpha <= 0.1)
					instance_destroy();
			};
		}
	};
}

with (sweet.marker) {
	dance = function() {
		timer = 0;
		con = 1;

		with (scr_marker_fancy(x + 2 + (irandom_range(-6, 6) * 2), y + 12 + (irandom_range(-6, 6) * 2), 3163)) {
			image_alpha = 3;
			var xpos = right_h() - left_h();
			var ypos = down_h() - up_h();
			hspeed = random_range(0, 3) * sign(xpos);
			vspeed = random_range(-4, -5) + ypos;
			gravity = 0.25;

			step_func = function() {
				image_alpha *= 0.8;

				if (image_alpha <= 0.1)
					instance_destroy();
			};
		}
	};
}

scr_populatechars();

if (!init)
	init = 1;

event_user(5);
