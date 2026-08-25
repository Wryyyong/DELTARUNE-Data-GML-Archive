if (!init) {
	if (!i_ex(obj_rhythmgame))
		exit;

	rhythm = 239;
	depth = obj_rhythmgame.depth - 100;
	init = true;
	darkness_surf = surface_create(camerawidth(), cameraheight());
}
