event_inherited();

if (hp <= 0)
	exit;

if (alternate_ralsei_hook && !no_act) {
	if (!global.pause_plat) {
		with (ral_hook) {
			if (ralsei_ready && other.con != 2) {
				other.con = 2;
				other.contimer = 0;

				with (obj_plat_follower) {
					if (name == "ralsei" && is_platform_mode)
						act_busy = true;
				}
			}

			x = other.x;
			y = other.y;
			image_angle = other.image_angle;
			image_alpha = other.image_alpha;
			image_xscale = other.image_xscale;
			image_yscale = other.image_yscale;
			image_index = other.image_index;
			visible = false;

			if (!global.pause_plat)
				depth = other.depth + 1;

			xoffset = lengthdir_x(4, image_angle - 90);
			hang_xoffset = xoffset;
			newx = x + hang_xoffset;
			yoffset = lengthdir_y(4, image_angle - 90);
			hang_yoffset = yoffset;
			newy = y + hang_yoffset;
		}
	}
} else if (!is_flower_gun && !no_act) {
	with (ral_hook) {
		if (!global.pause_plat) {
			hookscale = 1;
			image_xscale = other.image_xscale * hookscale;
			image_yscale = other.image_yscale * hookscale;

			if (ralsei_ready) {
				if (other.con != 1) {
					with (other) {
						con = 1;
						vspeed = 8;
					}
				} else {
				}
			}
		}

		_act.blocked = hookscale <= 0.1;
		x = other.x;
		y = other.y;
		image_angle = other.image_angle;
		image_alpha = other.image_alpha;
		visible = other.image_index != 1;

		if (!global.pause_plat)
			depth = other.depth + 1;

		xoffset = lengthdir_x(10, image_angle - 90);
		hang_xoffset = xoffset + 10;
		newx = x + hang_xoffset;
		yoffset = lengthdir_y(20, image_angle - 90);
		hang_yoffset = yoffset - 8;
		newy = y + hang_yoffset;

		if (other.con == 1) {
			with (other.flowertarget)
				targeted = -4;

			other.flowertarget = -4;
		}
	}
}

if (con == 8) {
}
