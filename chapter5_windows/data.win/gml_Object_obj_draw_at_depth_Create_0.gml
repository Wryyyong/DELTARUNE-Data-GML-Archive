if (!boss)
	exit;

copy_surface = -4;
startdepth = depth;
depth = startdepth - 1;
helper_marker = instance_create(0, 0, obj_marker_fancy);
helper_marker.owner = id;
helper_marker.depth = depth + 1;

with (helper_marker) {
	draw_func = function() {
		with (owner) {
			if (!surface_exists(copy_surface))
				copy_surface = surface_create(640, 480);

			if (surface_exists(application_surface))
				surface_copy(copy_surface, 0, 0, application_surface);
		}
	};
}
