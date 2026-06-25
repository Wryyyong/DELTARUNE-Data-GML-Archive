if (!instance_exists(obj_plat_player))
	exit;

if (!obj_plat_player.targetmode) {
	dirty = true;
	exit;
}

if (!surface_exists(rendersurf)) {
	rendersurf = surface_create(640, 480);
	dirty = true;
}

if (dirty)
	refresh_surface();

draw_surface(rendersurf, camerax(), cameray());
