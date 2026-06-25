var i = 0;

repeat (3) {
	draw_sprite_ext(sprite_index, 0, trail_x[i], trail_y[i], image_xscale * (1 - (i * 0.15)), image_yscale * (1 - (i * 0.15)), angle[0], image_blend, image_alpha * (0.5 - (i * 0.1)));
	i++;
}

draw_sprite_ext(sprite_index, 2, x, y, image_xscale, image_yscale, angle[1], image_blend, image_alpha * (1/3));
draw_sprite_ext(sprite_index, 1, x, y, image_xscale, image_yscale, angle[0], image_blend, image_alpha * (2/3));
draw_sprite_ext(sprite_index, 0, x, y, image_xscale, image_yscale, angle[0], image_blend, image_alpha);
