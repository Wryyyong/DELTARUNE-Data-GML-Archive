if (state == 0) {
	if ((anim_timer % 8) == 1) {
		var i = 0;

		repeat (2) {
			var sweat = scr_marker((x + 8) - (i * 1), y + 8 + (i * 4), spr_pixel_white);
			sweat.depth = depth - 4;

			with (sweat) {
				image_xscale = 0.5;
				image_yscale = 0.5;
				image_blend = c_aqua;
				hspeed = -2;
				vspeed = -2;
				gravity = 0.5;
				scr_doom(id, 6);
			}

			i++;
		}

		i = 0;

		repeat (2) {
			var sweat = scr_marker(x + 20 + (i * 1), y + 8 + (i * 4), spr_pixel_white);
			sweat.depth = depth - 4;

			with (sweat) {
				image_xscale = 0.5;
				image_yscale = 0.5;
				image_blend = c_aqua;
				hspeed = 2;
				vspeed = -2;
				gravity = 0.5;
				scr_doom(id, 6);
			}

			i++;
		}
	}
} else if (state == 1) {
	if ((anim_timer % 8) == 1) {
		var i = 0;

		repeat (2) {
			var sweat = scr_marker((x + 8) - (i * 1), y + 8 + (i * 4), spr_pixel_white);
			sweat.depth = depth - 4;

			with (sweat) {
				image_xscale = 0.5;
				image_yscale = 0.5;
				image_blend = c_aqua;
				hspeed = -2;
				vspeed = -2;
				gravity = 0.5;
				scr_doom(id, 6);
			}

			i++;
		}

		i = 0;

		repeat (2) {
			var sweat = scr_marker(x + 20 + (i * 1), y + 8 + (i * 4), spr_pixel_white);
			sweat.depth = depth - 4;

			with (sweat) {
				image_xscale = 0.5;
				image_yscale = 0.5;
				image_blend = c_aqua;
				hspeed = 2;
				vspeed = -2;
				gravity = 0.5;
				scr_doom(id, 6);
			}

			i++;
		}
	}
}
