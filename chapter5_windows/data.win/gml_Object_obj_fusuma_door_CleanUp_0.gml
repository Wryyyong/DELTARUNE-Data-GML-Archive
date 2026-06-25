if (depth_yoffset == 0) {
	for (var i = 0; i < array_length(blocks); i++)
		instance_destroy(blocks[i]);
}

if (surface_exists(clip_surface))
	surface_free(clip_surface);
