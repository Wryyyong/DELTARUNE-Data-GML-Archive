scr_prepare_parallax_draw(parallax_depth + parallax_z, 0.25);
image_index = lerp(0, 2, array_get(scr_platswap_yscale(), 0));

if (flasher != -4) {
	with (flasher) {
		x = other.x;
		y = other.y;
		scr_spritematch(other);
		depth = other.depth - 1;
	}
}
