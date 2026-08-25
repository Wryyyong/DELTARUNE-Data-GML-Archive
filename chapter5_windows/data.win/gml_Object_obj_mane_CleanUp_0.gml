ds_list_destroy(triangles);

if (variable_instance_exists(id, "ring_surf")) {
	if (surface_exists(ring_surf))
		surface_free(ring_surf);
}
