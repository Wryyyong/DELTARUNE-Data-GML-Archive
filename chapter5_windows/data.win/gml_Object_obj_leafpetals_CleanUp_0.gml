for (var i = 0; i < array_length(surf_confetti); i++) {
	if (surf_confetti[i] != -1 && surface_exists(surf_confetti[i]))
		surface_free(surf_confetti[i]);
}
