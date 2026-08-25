if (fancy) {
	draw_self_ext(undefined, undefined, undefined, y - 2, undefined, undefined, undefined, dark_col);
	draw_self_ext(undefined, undefined, undefined, undefined, undefined, undefined, undefined, outline_col);
	draw_self_ext(undefined, undefined, undefined, undefined, undefined, undefined, undefined, image_blend, clamp01(image_alpha - 0.5));
	draw_self_ext(undefined, undefined, undefined, undefined, undefined, undefined, undefined, fade_col, clamp01(image_alpha - 0.5));
} else {
	draw_self();
}
