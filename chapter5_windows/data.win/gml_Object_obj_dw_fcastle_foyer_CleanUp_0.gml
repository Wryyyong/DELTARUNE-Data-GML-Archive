if (surface_exists(merge_surface))
	surface_free(merge_surface);

if (surface_exists(draw_surface_0))
	surface_free(draw_surface_0);

if (surface_exists(draw_surface_1))
	surface_free(draw_surface_1);

if (surface_exists(draw_surface_mask))
	surface_free(draw_surface_mask);

if (sproutsound != undefined) {
	snd_stop(sproutsound);
	snd_free(sproutsound);
}

if (sproutsound2 != undefined) {
	snd_stop(sproutsound2);
	snd_free(sproutsound);
}
