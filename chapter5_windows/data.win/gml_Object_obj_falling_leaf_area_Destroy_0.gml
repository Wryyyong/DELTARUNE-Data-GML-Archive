for (var i = 0; i < array_length(leaves); i++) {
	if (instance_exists(leaves[i]))
		instance_destroy(leaves[i]);
}
