part_system_destroy(ps);

if (surface_exists(surf))
	surface_free(surf);

part_type_destroy(pt_petal);
