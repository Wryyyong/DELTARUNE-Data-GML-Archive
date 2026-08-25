var _cx = camerax();
var _cy = cameray();

if (pink_alpha > 0) {
	if (!surface_exists(petal_cut_surf))
		generate_petal_cut_surf();

	draw_surface(petal_cut_surf, (_cx + 100 + 640) - (pink_alpha * 640) - petal_cut_xbuffer, _cy);
}
