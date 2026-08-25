if (stick)
	image_angle = anchor.image_angle + image_angle_offset;

if (fancy_visuals) {
	var by = lerp(0, 1, base_yscale / 8);
	var s = -sign(image_xscale);

	for (var i = 1; i < 10; i++)
		draw_sprite_ext(spr_bullet_red_fancylaser, 0, x + (((60 * i) + ((timer * 4) % 60)) * s), y, 2 * s, by * 2.1, image_angle, c_yellow, image_alpha);

	draw_sprite_part_ext(spr_bullet_red_fancylaser, 0, 0, 0, (timer * 2) % 30, 40, x - (s * (0 - ((timer * 4) % 60))), y - (40 * by), -2 * s, by * 2.1, c_yellow, image_alpha);

	for (var i = 1; i < 10; i++)
		draw_sprite_ext(spr_bullet_red_fancylaser, 0, x + (((60 * i) + ((timer * 8) % 60)) * s), y, 2 * s, by * 2, image_angle, c_white, image_alpha);

	draw_sprite_part_ext(spr_bullet_red_fancylaser, 0, 0, 0, (timer * 4) % 30, 40, x - (s * (0 - ((timer * 8) % 60))), y - (40 * by), -2 * s, by * 2, c_white, image_alpha);
	var tt = by * (5 + (sin(timer * 0.4) * 4));
	draw_sprite_ext(spr_pxwhite, 0, x, y - tt, 640 * s, by * (2 + (2 * tt)), 0, c_black, image_alpha);
} else {
	var ys = image_yscale;
	var t = current_time / 100;
	image_yscale = base_yscale + (sin(t * 3) * 1);
	image_blend = mycolor;
	draw_self();
	image_yscale = base_yscale;
	image_blend = c_white;
	image_yscale = ys;
	draw_self();
}
