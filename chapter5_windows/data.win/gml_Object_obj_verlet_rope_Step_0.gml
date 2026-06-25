cull_buffer_top = abs(ystart - y);
cull_buffer_bottom = 100;
cull_buffer_left = 100;
cull_buffer_right = 100;

if (!init) {
	with (helper)
		remove_object(other.id);

	init = true;
}

is_simulating = false;

if (rope_active && (force_simulate || !is_culled) && !global.pause_plat) {
	simulate_segments();
	is_simulating = true;
}

if (is_culled && !force_simulate)
	exit;

var nx = nodes[0];
var ny = nodes[1];
nodes[0] += hspeed;
nodes[2] += hspeed;

if (variable_instance_exists(id, "y_plat")) {
	y_ow += vspeed;
	y_plat += vspeed;
	nodes[1] = lerp(y_ow, y_plat, array_get(scr_platswap_yscale(), 0));
} else {
}

var diffx = nodes[0] - nx;
var diffy = nodes[1] - ny;
nodes[3] += diffy;

if (diffx != 0) {
	for (var i = 1; i < nodecount; i++) {
		nodes[i * 4] += diffx;
		nodes[(i * 4) + 2] += diffx;
	}
}

if (diffy != 0) {
	for (var i = 1; i < nodecount; i++) {
		nodes[(i * 4) + 1] += diffy;
		nodes[(i * 4) + 3] += diffy;
	}
}

x = nodes[(nodecount - 1) * 4];
y = nodes[((nodecount - 1) * 4) + 1];
