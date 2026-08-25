if (state == "idle" || state == "moving")
	draw_sprite_ext(sprite_index, 0, x, y, image_xscale, image_yscale, image_angle, image_blend, 0.75);

if (state == "attack") {
	draw_sprite_ext(sprite_index, 1 + ((global.time * 0.5) % 2), x, y, my_scale1, my_scale1, image_angle, image_blend, 0.75);
	draw_sprite_ext(sprite_index, 1 + ((global.time * 0.5) % 2), x, y, my_scale2, my_scale2, image_angle, image_blend, 0.75);

	for (var _a = 1; _a <= floor(countdown * 0.33); _a++)
		draw_sprite_ext(sprite_index, 3, x, y, image_xscale, image_yscale, _a * 45, image_blend, image_alpha);
}
