if (!instance_exists(daddy))
	exit;

if (simple)
	exit;

if (daddy.has_gradient)
	layer_alpha[1] = 1 - (4 * daddy.suny);
else
	layer_alpha[1] = 0;

if (daddy.has_cave_walls) {
	layer_alpha[0] = 0;
	layer_alpha[2] = 0;
	layer_alpha[3] = 1;
} else {
	layer_alpha[3] = 0;
	layer_alpha[4] = 0;
}
