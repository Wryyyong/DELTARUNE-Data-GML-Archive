if (m_chasetype == 2) {
	image_speed = 0;
	image_index = 0;
	pacespeed = 0;
} else {
	image_speed = 0.1;
	var _img = floor(walk_index) % 4;

	if (_img == 0 || _img == 2) {
		if (lastdustframe != _img) {
			lastdustframe = _img;
			var _xadjust = (_img == 0) ? 10 : -10;
			scr_vfxsprite(4016, x + (sprite_width / 2) + _xadjust, bbox_bottom - 5, depth + 1, 0.3, undefined, undefined);
		}

		pacespeed = 0;
	} else {
		pacespeed = pacespeed_start;
	}
}

event_inherited();

if (chasetype < 0) {
	if (alertcon == 2)
		cancelwalk = 0;
	else
		cancelwalk = 1;

	if (alertcon == 2) {
		if ((obj_mainchara.x + (0.5 * obj_mainchara.sprite_width)) < (x + (0.5 * sprite_width)))
			sprite_index = spr_terracotta_attack_left;
		else
			sprite_index = spr_terracotta_attack_right;

		contimer++;

		if ((contimer % 30) == 10) {
			if (collision_rectangle(bbox_left - 200, bbox_top, bbox_right + 200, bbox_bottom, obj_mainchara, false, true)) {
				var xx = bbox_left + (0.5 * (bbox_right - bbox_left));
				var yy = bbox_top + (0.5 * (bbox_bottom - bbox_top));
				var boulder = instance_create(xx, yy, obj_projectile_terracotta_rock);

				with (boulder) {
					target = other;
					depth = other.depth - 5;
					scr_jump_to_point(obj_mainchara.x + (0.5 * obj_mainchara.sprite_width), y, 12, 30);
					scr_doom(self, 30);
				}
			} else {
				alerttimer = 0;
				alertcon = 0;
				pacecon = 0;
				alerted = 0;
				contimer = 0;
			}
		}
	}
}

if (scr_trigcheck_ext("fall", self) && !falling) {
	if (scr_onscreen(self))
		snd_play(snd_fall);

	falling = 1;
	gravity = 0.75;
	image_speed = 0;
	m_chasetype = 2;
}

if (falling) {
	image_angle += 2;
	falling++;
	x -= 4;
	y += (falling * 0.5);
}
