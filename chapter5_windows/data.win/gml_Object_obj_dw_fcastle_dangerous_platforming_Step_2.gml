with (npc_notevidencepapers) {
	if (variable_instance_exists(id, "y_ow") && instance_exists(marker))
		marker.y = y_ow + (30 * array_get(scr_platswap_yscale(), 0));
}
