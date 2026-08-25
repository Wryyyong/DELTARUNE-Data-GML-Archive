event_inherited();
performs_culling_checks = true;
scr_plat_set_depth_offset(-60);
helper = scr_platswap_init(id);
init = 0;
rope_active = false;
is_simulating = false;
broken = false;
render_limit = nodecount;
grav = 1;
iter = 2;
forces = [];
nodecount *= 0.5;
nodelength *= 2;
force_simulate = false;

constrain_segments = function() {
	for (var i = 0; i < (nodecount - 1); i++) {
		var _ii = i * 4;
		var dv = point_distance(nodes[_ii], nodes[_ii + 1], nodes[_ii + 4], nodes[_ii + 5]);
		var dx = nodes[_ii] - nodes[_ii + 4];
		var dy = nodes[_ii + 1] - nodes[_ii + 5];
		var err = nodelength - dv;
		var deltax = 0;
		var deltay = 0;

		if (dx != 0)
			deltax = (err * dx) / dv;

		if (dy != 0)
			deltay = (err * dy) / dv;

		if (i > 0) {
			nodes[_ii] = nodes[_ii] + (0.5 * deltax);
			nodes[_ii + 1] = nodes[_ii + 1] + (0.5 * deltay);
			nodes[_ii + 4] = nodes[_ii + 4] - (0.5 * deltax);
			nodes[_ii + 5] = nodes[_ii + 5] - (0.5 * deltay);
		} else {
			nodes[_ii + 4] = nodes[_ii + 4] - deltax;
			nodes[_ii + 5] = nodes[_ii + 5] - deltay;
		}
	}
};

simulate_segments = function() {
	var al_forces = array_length(forces);

	for (var i = 1; i < nodecount; i++) {
		var _ii = i * 4;
		var velx = nodes[_ii] - nodes[_ii + 2];
		var vely = nodes[_ii + 1] - nodes[_ii + 3];
		nodes[_ii + 2] = nodes[_ii];
		nodes[_ii + 3] = nodes[_ii + 1];
		vely += grav;
		var v2x = 0;
		var v2y = 0;
		var j = al_forces - 2;

		while (j >= 0) {
			v2x += forces[j];
			v2y += forces[j + 1];
			forces[j] *= 0.9;
			forces[j + 1] *= 0.9;

			if ((abs(forces[j]) + abs(forces[j + 1])) < 0.1) {
				array_delete(forces, j, 2);
				al_forces -= 2;
			}

			j -= 2;
		}

		velx += v2x;
		vely += v2y;
		nodes[_ii] += velx;
		nodes[_ii + 1] += vely;
	}

	for (var i = 0; i < iter; i++)
		constrain_segments();
};

add_force = function(arg0, arg1) {
	array_push(forces, arg0);
	array_push(forces, arg1);
};

reset_forces = function() {
	forces = [];
};

nodecount = floor(nodecount);
nodes = array_create(4 * nodecount, xstart);
var dy = nodelength;

for (var i = 0; i < nodecount; i++) {
	var yy = ystart + (i * dy);
	nodes[(i * 4) + 1] = yy;
	nodes[(i * 4) + 3] = yy;
}

simulate_segments();
