if (i_ex(obj_heart) && !active) {
	active = true;
	visible = true;
	mask_index = sprite_index;

	with (bottom)
		visible = true;
}

if (!i_ex(obj_heart) && active) {
	instance_destroy();
	exit;
}

if (active) {
	with (obj_heart) {
		if (x > xprevious)
			other.goal = -1;

		if (x < xprevious)
			other.goal = 1;

		other.image_xscale = scr_approach(other.image_xscale, other.goal, 0.7);
		other.x = (x + 10) - (10 * other.image_xscale);
		other.y = y + 10;
	}

	with (bottom) {
		x = other.x;
		y = other.y;
		image_xscale = other.image_xscale;
		image_yscale = other.image_yscale;
	}

	box1 = [x - (10 * image_xscale), y - 5, x - (70 * image_xscale), y + 5];
	box2 = [x - (70 * image_xscale), y - 8, x - (80 * image_xscale), y + 8];
	box3 = [x - (0 * image_xscale), y - 8, x - (10 * image_xscale), y + 8];

	with (obj_bullet_ballperson) {
		if (hooped)
			continue;

		var _box = [x - 5, y - 5, x + 5, y + 5];

		if (rectangle_in_rectangle(_box[0], _box[1], _box[2], _box[3], other.box2[0], other.box2[1], other.box2[2], other.box2[3]) || rectangle_in_rectangle(_box[0], _box[1], _box[2], _box[3], other.box3[0], other.box3[1], other.box3[2], other.box3[3])) {
			hooped = true;
		} else if (rectangle_in_rectangle(_box[0], _box[1], _box[2], _box[3], other.box1[0], other.box1[1], other.box1[2], other.box1[3])) {
			hooped = true;
			other.do_mercy(3);
		}
	}

	with (obj_bullet_trash) {
		if (hooped)
			continue;

		var _box = [x - 5, y - 5, x + 5, y + 5];

		if (rectangle_in_rectangle(_box[0], _box[1], _box[2], _box[3], other.box2[0], other.box2[1], other.box2[2], other.box2[3]) || rectangle_in_rectangle(_box[0], _box[1], _box[2], _box[3], other.box3[0], other.box3[1], other.box3[2], other.box3[3])) {
			hooped = true;
		} else if (rectangle_in_rectangle(_box[0], _box[1], _box[2], _box[3], other.box1[0], other.box1[1], other.box1[2], other.box1[3])) {
			hooped = true;
			other.do_mercy(2);
		}
	}

	with (obj_bullet_trash_extra) {
		if (hooped)
			continue;

		var _box = [x - 5, y - 5, x + 5, y + 5];

		if (rectangle_in_rectangle(_box[0], _box[1], _box[2], _box[3], other.box2[0], other.box2[1], other.box2[2], other.box2[3]) || rectangle_in_rectangle(_box[0], _box[1], _box[2], _box[3], other.box3[0], other.box3[1], other.box3[2], other.box3[3])) {
			hooped = true;
		} else if (rectangle_in_rectangle(_box[0], _box[1], _box[2], _box[3], other.box1[0], other.box1[1], other.box1[2], other.box1[3])) {
			hooped = true;
			other.do_mercy(1);
		}
	}
}
