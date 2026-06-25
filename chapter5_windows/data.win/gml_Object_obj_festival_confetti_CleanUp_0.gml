if (variable_instance_exists(id, "surf_confetti")) {
	for (var i = 0; i < array_length(surf_confetti); i++) {
		if (surface_exists(surf_confetti[i]))
			surface_free(surf_confetti[i]);
	}
}
