source_depth = 2000000;

if (!far_background) {
	with (obj_plat_fusumawall)
		other.source_depth = min(other.source_depth, depth);
}

if (far_background)
	source_depth = 15775100;

depth = source_depth - 1;
