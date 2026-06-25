safe_delete(obj_rhythmgame_chart);
safe_delete(obj_rhythmgame_effects);
safe_delete(obj_music_event_manager);
safe_delete(obj_rhythmgame_performer);
safe_delete(obj_rhythmgame_spotlights);
safe_delete(obj_rhythmgame_crowd);

with (obj_rhythmgame_spotlight_solo)
	instance_destroy();

if (v_ex("silhouette_surf") && surface_exists(silhouette_surf))
	surface_free(silhouette_surf);

if (v_ex("lyric_surface") && surface_exists(lyric_surface[1]))
	surface_free(lyric_surface[1]);

if (v_ex("lyric_surface") && surface_exists(lyric_surface[0]))
	surface_free(lyric_surface[0]);

if (v_ex("lyric_raw") && surface_exists(lyric_raw))
	surface_free(lyric_raw);

if (global.chapter != 3)
	snd_free_all();
