part_system_destroy(ps);
part_system_destroy(ps2);

if (surface_exists(surf))
	surface_free(surf);

part_type_destroy(pt_petal);
part_type_destroy(pt_petal_whirl);
