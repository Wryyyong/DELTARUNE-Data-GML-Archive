delaytimer += 1;

if (delaytimer == delay) {
	vspeed = -5 - random(2);
	hspeed = 10;
	vstart = vspeed;
	flip = 90;
}

if (delaytimer >= delay && !disappear) {
	draw_set_color(c_yellow);

	if (hspeed > 0)
		hspeed -= 1;

	if (hspeed < 0)
		hspeed += 1;

	if (abs(hspeed) < 1)
		hspeed = 0;

	if (init == 0) {
		damagemessage = string(round(damage));
		init = 1;
	}

	draw_set_font(global.damagefont);
	draw_set_halign(fa_right);
	var _xxx = 0;
	var _digit = 0;

	if (sever && severed < 1)
		severed += 0.05;

	if (regrowing)
		regrow_frame += 0.4;

	repeat (3) {
		if ((image_alpha - severed) > 0) {
			draw_sprite_ext(spr_fakedamage, 1, x - _xxx, y, (image_xscale * 3) - stretch, stretch * 2, image_angle, image_blend, image_alpha);
			draw_sprite_ext(spr_fakedamage, 2, (x - _xxx) + (severed * 16), y + (severed * 8), (image_xscale * 3) - stretch, stretch * 2, image_angle, image_blend, image_alpha - severed);
		} else {
			var _frame = clamp(regrow_frame - regrow_offsets[_digit], 0, 4);
			draw_sprite_ext(spr_fakedamage_0, _frame, x - _xxx, y, (image_xscale * 3) - stretch, stretch * 2, image_angle, image_blend, image_alpha);
		}

		_digit++;
		_xxx += 20;
	}

	draw_set_halign(fa_left);

	if (bounces < 2)
		vspeed += 1;

	if (y > ystart && bounces < 2 && killactive == 0) {
		y = ystart;
		vspeed = vstart / 2;
		bounces += 1;
	}

	if (bounces >= 2 && killactive == 0) {
		vspeed = 0;

		if (snapback)
			y = ystart;
	}

	if (stretchgo == 1)
		stretch += 0.4;

	if (stretch >= 1.2) {
		stretch = 1;
		stretchgo = 0;
	}
}

if (global.fighting == 1) {
	if (stayincamera == 1) {
		if (x >= (xx + 600))
			x = xx + 600;
	}
}

if (disappear) {
	y += 0.1;
	image_alpha -= 0.05;

	if (image_alpha <= 0)
		instance_destroy();

	var _xxx = 0;

	repeat (3) {
		draw_sprite_ext(spr_fakedamage_0, 4, x - _xxx, y, (image_xscale * 3) - stretch, stretch * 2, image_angle, image_blend, image_alpha);
		_xxx += 20;
	}
}
