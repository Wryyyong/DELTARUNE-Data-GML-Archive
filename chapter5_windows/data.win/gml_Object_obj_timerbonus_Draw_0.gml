draw_sprite_ext(spr_glowpuzzletimer, 1, x, y, image_xscale, image_yscale, image_angle, col, image_alpha);
draw_sprite_ext(spr_glowpuzzletimer, 2, x, y, image_xscale, image_yscale, image_angle, col, image_alpha);
draw_sprite_ext(spr_timer_digits, ones, x - (7 * image_xscale), y - 1, image_xscale, image_yscale, image_angle, col, image_alpha);

if (tens > 0)
	draw_sprite_ext(spr_timer_digits, 10 + tens, x - (7 * image_xscale), y - 1, image_xscale, image_yscale, image_angle, col, image_alpha);

draw_sprite_ext(spr_timer_digits, frac2, x + (15 * image_xscale), y - 1, image_xscale, image_yscale, image_angle, col, image_alpha);
draw_sprite_ext(spr_timer_digits, 10 + frac1, x + (15 * image_xscale), y - 1, image_xscale, image_yscale, image_angle, col, image_alpha);
