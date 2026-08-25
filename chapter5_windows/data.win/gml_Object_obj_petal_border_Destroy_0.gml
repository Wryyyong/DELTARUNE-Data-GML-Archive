for (var i = 0; i < petals; i++) {
	if (instance_exists(petal[i]))
		instance_destroy(petal[i]);
}
