ds_list_destroy(this_frame_objects);
ds_list_destroy(cachelist);

if (surface_exists(surf))
	surface_free(surf);

if (surface_exists(tilesurf))
	surface_free(tilesurf);
