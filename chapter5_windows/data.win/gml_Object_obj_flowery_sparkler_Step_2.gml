if (init && i_ex(target)) {
	if (target.sprite_index != sprite || debug) {
		sprite = target.sprite_index;
		xoffset = 12;
		yoffset = 16;

		if (sprite == spr_flowery_idle2) {
			xoffset = 15;
		} else if (sprite == spr_flowery_fmv_pose) {
			xoffset = 5;
			yoffset = 15;
		} else if (sprite == spr_flowery_pose_point_cooler) {
			xoffset = 10;
			yoffset = 16;
		} else if (sprite == spr_flowery_pose_point_cooler_right) {
			xoffset = 8;
			yoffset = 16;
		} else if (sprite == spr_flowery_gestureup_right) {
			xoffset = 5;
			yoffset = 15;
		} else if (sprite == spr_flowery_lookup_nojacket) {
			xoffset = 14;
			yoffset = 17;
		} else if (sprite == spr_flowery_lookup) {
			xoffset = 15;
			yoffset = 16;
		} else if (sprite == spr_flowery_walk_right_jacket_hand_up) {
			xoffset = 13;
			yoffset = 15;
		}

		xoffset *= target.image_xscale;
		yoffset *= target.image_yscale;
	}

	x = target.x + xoffset;
	y = target.y + yoffset;
	depth = target.depth;
	timer++;

	if (timer >= rate) {
		var _angle = angler - 45;
		var _xx = x + lengthdir_x(20, _angle);
		var _yy = y + (lengthdir_y(20, _angle) * 1.5);
		var _sparkle = instance_create(_xx, _yy, obj_animation);

		with (_sparkle) {
			direction = random_range(0, 360);
			speed = random_range(0, 0.2);
			sprite_index = spr_tinysparkle_x;
			image_blend = make_color_hsv(((direction / 180) % 360) * 255, 60, 255);
			depth = other.depth + choose(-10, 10);
			image_xscale = 2;
			image_yscale = 2;
			image_speed = 0.25;
			image_index = 0;
		}

		if (volume > 0) {
			var _pitch = random(0.5) + 1.5;
			snd_play_x(snd_scissorbell, volume * 0.2, _pitch);
		}

		timer = 0;
		rate = random_range(8, 16);
		angler += random_range(110, 250);
		angler %= 270;
	}
}
